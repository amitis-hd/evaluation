"""Recovery (port of RecoveryManager, RecoveryTools and FailureReport). Stateless: what one recovery needs is in the
session's failure report and in working memory.

  gather   revert the edits the last recovery applied if the step failed again before a check approved them, and
           build the failure report
  recover  the LLM chooses an ordered list of tools (CHOOSE_TOOLS), then writes each tool's input (TOOL_INPUT). Each
           tool checks and applies its input; a rejected input goes back to the LLM with the errors. No loop beyond
           that: if the fix does not work, the step fails and is recovered again.

A failed check is not followed by editModel or look: the world differed from what the plan expected, the check
already observed what differed, and the model of the robot's own actions is not what was wrong.
After the tools the goal is always planned again in words: recovery repairs what the robot knows, it does not plan.

A tool may ask the world something (look): its run() is then a generator, run with `yield from`.
"""
from __future__ import annotations

import inspect
from dataclasses import dataclass, field

from bench import pddl as P

from .compact import Entries, clip, one_line
from .llm_manager import Function
from .memory import EDIT_FORMAT
from .model import literal_parts

AFTERWARDS = "The goal is planned again from the current state, with what you learned, unless you give up."
NOT_AFTER_CHECK = {"editModel", "look"}


# ============================================================================================= the failure report


@dataclass
class FailureReport:
    goal: str
    failed: str                       # what failed: a step, a check, a subgoal, or the goal itself
    reasons: list
    expected_actual: list
    failed_step: int
    kind: str                         # step | check | subgoal | goal | planning
    info: str = ""
    plan: list = field(default_factory=list)
    history: list = field(default_factory=list)
    edits: list = field(default_factory=list)
    reverted_now: list = field(default_factory=list)
    recoveries: list = field(default_factory=list)
    knowledge: list = field(default_factory=list)
    monitored: list = field(default_factory=list)
    executed: list = field(default_factory=list)

    def summary(self, brief: bool = False) -> str:
        """What failed and why; brief: only the first reason (what was seen, without the LLM's comment on it)."""
        reasons = self.reasons[:1] if brief and self.kind == "goal" else self.reasons
        return f"{self.failed} failed" + (f": {'; '.join(reasons)}" if reasons else "")

    def render(self, brief: bool = False) -> Entries:
        """The report for a prompt, one entry per section; sections with nothing in them are left out. brief: what
        failed and why, the plan and the edits, without the history (for writing one tool's input)."""
        out = [f"Goal: {self.goal}\nWhat failed: {self.failed}\nFailure reasons: "
               + (one_line("; ".join(self.reasons)) or "(none given)") + "\nFailed step: "
               + ("not a step of the current plan" if self.failed_step < 0 else str(self.failed_step))]

        def section(title, lines):
            if lines:
                out.append(f"{title}:\n" + "\n".join("- " + l for l in lines))
        if self.expected_actual != self.reasons:
            section("Expected vs. what holds now", self.expected_actual)
        if self.info:
            out.append("Note: " + self.info)
        section("Plan", self.plan)
        section("Model edits made for this goal", self.edits)
        section("Reverted now (the step they were meant to fix failed again)", self.reverted_now)
        if not brief:
            section("Earlier recoveries of this goal", self.recoveries[-4:])
            section("Relevant knowledge", self.knowledge)
            section("Recent events", self.history)
            section("Steps executed last, in every subgoal (oldest first)", ["; ".join(self.executed)] if self.executed else [])
            section("Checked facts and their history (oldest first)", self.monitored)
        return Entries(out, sep="\n\n", drop=False)


SHOWN_ELSEWHERE = ("plan: ", "failure: ", "recovery: ", "recovery ended")       # events the report has its own section for


def gather(agent, session, failed: str, reasons: list, kind: str, failed_step: int = -1, info: str = "",
           expected_actual: list | None = None) -> FailureReport:
    mem = agent.memory
    reverted = mem.revert_pending(session.gid, "the step failed again before any check passed")
    if reverted and session.world is not None:
        session.world = session.world.live_ancestor()
    names = {failed.strip("()").split()[0]} if failed.startswith("(") else set()
    for lit in session.goal_literals():
        names.add(lit.replace("(not ", "").strip("()").split()[0])
    plan = [f"{i}: {s.text()}" + ("   <-- failed" if i == failed_step else "") for i, s in enumerate(session.steps)]
    report = FailureReport(
        goal=P.to_str(session.goal), failed=failed, reasons=list(reasons),
        expected_actual=expected_actual or [], failed_step=failed_step, kind=kind, info=info, plan=plan,
        history=[clip(one_line(h), 45) for h in session.recent(10) if not h.startswith(SHOWN_ELSEWHERE)][-6:], edits=[w.render() for w in mem.worlds],
        reverted_now=[w.render() for w in reverted], recoveries=mem.recoveries[-agent.cfg["knowledge_limit"]:],
        knowledge=mem.relevant(names), monitored=agent.checked_history(),
        executed=agent.executed[-12:])
    session.report = report
    session.log("failure: " + report.summary())
    return report


# ============================================================================================= tools


@dataclass
class Result:
    status: str                  # ok | rejected | failed
    message: str = ""
    errors: list = field(default_factory=list)

    @staticmethod
    def ok(m):
        return Result("ok", m)

    @staticmethod
    def rejected(errs):
        return Result("rejected", "", [errs] if isinstance(errs, str) else list(errs))

    @staticmethod
    def failed(why):
        return Result("failed", why, [why])


class Context:
    def __init__(self, agent, session, report, explanation):
        self.agent, self.session, self.report, self.explanation = agent, session, report, explanation
        self.results: list[str] = []


class Tool:
    name = ""
    description = ""
    input_format = ""

    def run(self, inp: dict, ctx: Context):
        raise NotImplementedError


class EditModel(Tool):
    name = "editModel"
    description = "change the robot's model (facts it believes, an action's preconditions or effects) because it is wrong"
    input_format = EDIT_FORMAT

    def run(self, inp, ctx):
        likelihood = float(inp.get("likelihood", 0.6) or 0.6)
        w, errs = ctx.agent.memory.apply(ctx.session, ctx.explanation, likelihood, inp.get("edits"),
                                         ctx.report.summary())
        if errs:
            return Result.rejected(errs)
        return Result.ok(f"applied as W{w.id}: {[e.get('op') for e in w.edits]}")


class RevertEdits(Tool):
    name = "revertEdits"
    description = "undo earlier model edits (by world id, e.g. W5) that turned out wrong"
    input_format = """{"worlds": [5, 7], "why": "..."}
Ids of applied or approved edits listed under "Model edits made for this goal". Edits made on top of them are
reverted too."""

    def run(self, inp, ctx):
        ids = inp.get("worlds")
        if not isinstance(ids, list) or not ids:
            return Result.rejected('"worlds" must be a non-empty list of ids')
        mem, targets, errs = ctx.agent.memory, [], []
        for i in ids:
            try:
                n = int(str(i).lstrip("Ww"))
            except ValueError:
                errs.append(f"{i} is not a world id")
                continue
            w = mem.find(n)
            if w is None:
                errs.append(f"no edit W{n}")
            elif not w.live():
                errs.append(f"W{n} is {w.status}, not applied")
            else:
                targets.append(w)
        if errs:
            return Result.rejected(errs)
        done = []
        for w in targets:
            done += [f"W{r.id}" for r in mem.revert(w, str(inp.get("why") or "reverted by recovery"))]
        if ctx.session.world is not None:
            ctx.session.world = ctx.session.world.live_ancestor()
        return Result.ok(f"reverted {done}")


class UpdateBelief(Tool):
    name = "updateBelief"
    description = "correct what the robot believes about the current state (assert or retract facts)"
    input_format = """{"assert": ["(placed-at cup table)"], "retract": ["(holding cup)"]}
Ground facts only, with predicates and objects of the domain. Facts the robot sees cannot be retracted."""

    def run(self, inp, ctx):
        m = ctx.agent.model
        add, rem, errs = [], [], []
        for key, lst in (("assert", add), ("retract", rem)):
            vals = inp.get(key) or []
            if not isinstance(vals, list):
                errs.append("assert and retract must be lists")
                continue
            for f in vals:
                try:
                    pos, atom = literal_parts(str(f))
                    e = m.check_atom(atom)
                    if not pos:
                        e.append(f"{f}: give the fact itself")
                    if key == "retract" and atom in m.visible:
                        e.append(f"{f} is seen to be true; it cannot be retracted")
                    errs += e
                    lst.append(atom)
                except P.PDDLError as ex:
                    errs.append(f"{f}: {ex}")
        if not add and not rem and not errs:
            errs.append("give at least one fact to assert or retract")
        if errs:
            return Result.rejected(errs)
        for a in rem:
            m.asserted.discard(a)
            m.removed.add(a)
        for a in add:
            m.asserted.add(a)
            m.removed.discard(a)
        return Result.ok(f"asserted {[P.atom_str(a) for a in add]}, retracted {[P.atom_str(a) for a in rem]}")


class Look(Tool):
    name = "look"
    description = "look at an object and ask about what is seen (by default: what explains the failure); the answer is saved for later plans"
    input_format = """{"object": "<an object of the problem>", "question": "<a question about it>"}
question: optional; leave it out to ask what explains why the failed step failed."""

    def run(self, inp, ctx):
        obj = str(inp.get("object", "")).strip().lower()
        if obj not in ctx.agent.model.objects:
            return Result.rejected(f"there is no object called {obj or '(none given)'}")
        q = str(inp.get("question", "") or "").strip() or (
            f"The robot tried {ctx.report.failed} and it failed. What about this object could explain the failure?")
        answer = yield from ctx.agent.look(obj, q, f"after {ctx.report.summary()}")
        if not answer:
            return Result.failed("nothing could be seen")
        return Result.ok(f"looking at {obj}: {answer}")


class Lesson(Tool):
    name = "lesson"
    description = "save what was learned (how something in the world works, or how to act) for later plans and recoveries"
    input_format = """{"text": "<what was learned, as a fact about the things involved>", "about": ["<action or predicate name>", ...]}"""

    def run(self, inp, ctx):
        text = str(inp.get("text", "") or "").strip()
        if not text:
            return Result.rejected('"text" is required')
        about = [str(a) for a in (inp.get("about") or [])]
        ctx.agent.memory.lesson(P.to_str(ctx.session.goal), ctx.report.summary(), text, about)
        return Result.ok("noted")


class Replan(Tool):
    name = "replan"
    description = "tell the planner what the next plan must take into account"
    input_format = '{"guidance": "what the new plan must take into account"}'

    def run(self, inp, ctx):
        g = str(inp.get("guidance", "") or "").strip()
        ctx.session.next_setup = {"guidance": ctx.explanation + ("\n" + g if g else "")}
        return Result.ok("noted for the next plan")


class GiveUp(Tool):
    name = "giveUp"
    description = "the goal cannot be achieved: let it fail"
    input_format = '{"reason": "..."}'

    def run(self, inp, ctx):
        ctx.session.next_setup = {"give_up": str(inp.get("reason", "") or "").strip() or ctx.explanation}
        return Result.ok("giving up")


DECISIONS = ("REPAIR", "DROP_STEP", "RETHINK")
ROLES = ("core", "support", "extra", "none")
METHOD_STATUS = {"REPAIR": "INTERRUPTED", "DROP_STEP": "INTERRUPTED", "RETHINK": "REFUTED"}


def decision_guidance(decision: str, core: str, explanation: str) -> str:
    """What the next plan is told about the method, from the recovery's decision."""
    core = core or "the step that makes the goal true"
    if decision == "REPAIR":
        return (f"KEEP THE METHOD (core: {core}). Repair only what failed: {explanation} "
                "Keep the other steps that served the core; do not add new precautions.")
    if decision == "DROP_STEP":
        return (f"KEEP THE METHOD (core: {core}). Leave out the step that failed and every other step that "
                "neither prepares nor is the core.")
    return (f"THE METHOD IS REFUTED (core: {core}): {explanation} Use a different method; reconsider first any "
            "earlier method marked INTERRUPTED.")


def default_tools() -> list[Tool]:
    return [EditModel(), RevertEdits(), UpdateBelief(), Look(), Lesson(), Replan(), GiveUp()]


# ============================================================================================= the manager


@dataclass
class Outcome:
    explanation: str
    results: list
    ended: str


class RecoveryManager:
    def __init__(self, agent, tools: list[Tool] | None = None):
        self.agent = agent
        self.tools = {t.name: t for t in (tools or default_tools())}

    def menu(self, report: FailureReport) -> list[Tool]:
        menu = list(self.tools.values())
        if report.kind == "check":
            menu = [t for t in menu if t.name not in NOT_AFTER_CHECK]
        if not self.agent.cfg.get("look", True):
            menu = [t for t in menu if t.name != "look"]
        return menu

    def recover(self, session):
        """Generator: runs a recovery for the session's failure report. Returns an Outcome."""
        agent, report = self.agent, session.report
        agent.stats["recoveries"] += 1
        menu = self.menu(report)
        slots = {"goal": report.goal, "afterwards": AFTERWARDS, "report": report.render(),
                 "tools": "\n".join(f"- {t.name}: {t.description}" for t in menu)}
        explanation, chosen, feedback, thread = None, None, "", None
        for _ in range(agent.cfg["llm_attempts"]):
            slots["feedback"] = feedback
            slots["problem"] = agent.model.problem_pddl(session.goal)
            js, _, thread = agent.llm.call_json(Function.CHOOSE_TOOLS, slots, thread)
            errs, picked = [], []
            if not isinstance(js, dict):
                errs.append('expected one JSON object with "decision", "core", "failed_step_role", "explanation" '
                            'and "tools"')
            else:
                why = str(js.get("explanation", "") or "").strip()
                if not why:
                    errs.append('"explanation" is required')
                decision = str(js.get("decision", "") or "").strip().upper().replace(" ", "_")
                if decision not in DECISIONS:
                    errs.append(f'"decision" must be one of {", ".join(DECISIONS)}')
                role = str(js.get("failed_step_role", "") or "none").strip().lower()
                if role not in ROLES:
                    errs.append(f'"failed_step_role" must be one of {", ".join(ROLES)}')
                core = str(js.get("core", "") or "").strip()
                names = js.get("tools")
                if not isinstance(names, list):
                    errs.append('"tools" must be a list of tool names (empty for none)')
                else:
                    for n in names:
                        t = self.tools.get(str(n))
                        if t is None or t not in menu:
                            errs.append(f'"{n}" is not one of the tools listed')
                        else:
                            picked.append(t)
            if not errs:
                explanation, chosen = why, picked
                break
            feedback = "Your answer was rejected:\n- " + "\n- ".join(errs)
        if chosen is None:
            return self._finish(session, report, "", [], "no valid tool choice from the LLM")
        status = METHOD_STATUS[decision]
        agent.stats["decision_" + decision.lower()] = agent.stats.get("decision_" + decision.lower(), 0) + 1
        if session.tried and "[method:" not in session.tried[-1]:
            session.tried[-1] += f"  [method: {status}; failed step was {role}]"
        session.log(f"recovery: {decision} (failed step: {role}; core: {core or '?'}): {explanation} "
                    f"-> {[t.name for t in chosen]}")

        ctx = Context(agent, session, report, explanation)
        for tool in chosen:
            agent.stats["tool_" + tool.name] = agent.stats.get("tool_" + tool.name, 0) + 1
            inp_slots = {"tool": tool.name, "description": tool.description, "format": tool.input_format,
                         "explanation": clip(explanation, 200), "afterwards": AFTERWARDS, "report": report.render(brief=True),
                         "previous": Entries(ctx.results)}
            fb, result, thread = "", None, None
            for _ in range(agent.cfg["llm_attempts"]):
                inp_slots["feedback"] = fb
                inp_slots["problem"] = agent.model.problem_pddl(session.goal)
                js, _, thread = agent.llm.call_json(Function.TOOL_INPUT, inp_slots, thread)
                if not isinstance(js, dict):
                    result = Result.rejected("expected one JSON object in the tool's format")
                else:
                    try:
                        r = tool.run(js, ctx)
                        result = (yield from r) if inspect.isgenerator(r) else r
                    except Exception as e:                 # a tool error is a failed tool, not a crash
                        result = Result.failed(f"{tool.name} raised {type(e).__name__}: {e}")
                if result.status != "rejected":
                    break
                fb = "Your input was rejected:\n- " + "\n- ".join(result.errors)
                session.log(f"{tool.name} rejected: {result.errors}")
            if result is None or result.status == "rejected":
                ctx.results.append(f"{tool.name}: rejected {result.errors if result else ''}")
                return self._finish(session, report, explanation, ctx.results, f"{tool.name} input still rejected")
            ctx.results.append(f"{tool.name}: {result.message}")
            if result.status == "failed":
                return self._finish(session, report, explanation, ctx.results, f"{tool.name} failed")
        self._steer(session, decision_guidance(decision, core, explanation))
        return self._finish(session, report, explanation, ctx.results, "done")

    @staticmethod
    def _steer(session, line: str):
        """Puts the decision in front of whatever the tools left for the next plan (giving up is left alone)."""
        setup = session.next_setup or {}
        if setup.get("give_up"):
            return
        g = "\n".join(x for x in setup.get("guidance", "").splitlines() if x.strip() and x.strip() not in line)
        session.next_setup = {**setup, "guidance": line + ("\n" + g if g else "")}

    def _finish(self, session, report, explanation, results, ended) -> Outcome:
        self.agent.memory.add_recovery("goal", report.summary(), explanation, list(results), ended)
        session.log(f"recovery ended: {ended}")
        return Outcome(explanation, list(results), ended)
