"""Run one framework on one world and record what happened.

Visibility rules (what the framework is told)
---------------------------------------------
* The state file it receives contains a fact only if its predicate and objects exist in the
  AGENT files and the fact is not hidden.
* Hidden facts = oracle :init facts in the agent's vocabulary that the agent :init leaves out.
  A hidden fact stops being hidden when the framework observes it, or when one of its own
  actions changes it (you see what you just did).
* Facts using oracle-only predicates never appear in the state file; they are only returned
  by an Observe request.
* When a step fails, a failed condition is named only if the agent domain's own precondition
  for that action already contains it. Anything else is reported as "a condition you did not
  know about" (failure_detail="masked"). Use "full" to always name it, "none" to never.
"""
from __future__ import annotations

import time
import traceback
from dataclasses import asdict

from . import pddl as P
from .protocol import (Continue, Done, Feedback, GiveUp, Observation, Observe, Plan, Task,
                       Unsolvable)


def action_pddl(act: P.Action) -> str:
    params = " ".join(f"{v} - {t}" for v, t in act.params)
    return (f"(:action {act.name}\n  :parameters ({params})\n"
            f"  :precondition {P.to_str(act.pre) if act.pre else '()'}\n"
            f"  :effect {P.to_str(act.eff) if act.eff else '()'})")


def stated_notes(problem_text: str) -> dict:
    """atom -> 'stated: "..."' for every fact on a line of the agent problem marked ; @stated "quote".
    The state files the harness writes after each step keep these words next to the fact for as long as the
    fact stays true, so a framework sees the scenario's own constraint (e.g. "the books are too large for the
    chair") throughout the episode, not only in the first problem file."""
    import re
    notes = {}
    for line in problem_text.splitlines():
        code, sep, comment = line.partition(";")
        m = re.search(r"@stated\s+(.*)", comment) if sep else None
        if not m:
            continue
        for a in re.findall(r"\([^()]*\)", code):
            try:
                notes[P.parse_atom(a)] = "stated: " + m.group(1).strip()
            except P.PDDLError:
                pass
    return notes


def _flatten_and(f) -> list:
    if not f:
        return []
    if f[0] == "and":
        return [c for x in f[1:] for c in _flatten_and(x)]
    return [f]


def _formula_preds_atoms(f, b, preds: set, atoms: set):
    if not isinstance(f, list) or not f:
        return
    op = f[0]
    if op in ("and", "or", "not", "imply"):
        for x in f[1:]:
            _formula_preds_atoms(x, b, preds, atoms)
    elif op in ("exists", "forall"):
        _formula_preds_atoms(f[2], b, preds, atoms)
    elif op == "when":
        _formula_preds_atoms(f[1], b, preds, atoms)
        _formula_preds_atoms(f[2], b, preds, atoms)
    elif op != "=":
        preds.add(op)
        g = tuple(b.get(x, x) for x in f)
        if not any(x.startswith("?") for x in g[1:]):
            atoms.add(g)


def _no_comments(pddl: str) -> str:
    """The problem file without its comments: they quote the natural-language prompt (; @stated "...")."""
    lines = (line.split(";", 1)[0].rstrip() for line in pddl.splitlines())
    return "\n".join(line for line in lines if line) + "\n"


class Episode:
    def __init__(self, pid: str, texts: dict, meta: dict, framework, max_steps=30, max_calls=60,
                 failure_detail="masked", allow_action_inspection=True, syntax="strict"):
        self.pid, self.meta, self.fw = pid, meta, framework
        self.syntax = syntax                     # "strict": steps must be exactly (action-name arg ...)
        self.oracle = P.World.from_text(texts["oracle_domain.pddl"], texts["oracle_problem.pddl"])
        self.agent = P.World.from_text(texts["agent_domain.pddl"], texts["agent_problem.pddl"])
        self.agent_text = (texts["agent_domain.pddl"], _no_comments(texts["agent_problem.pddl"]))
        self.max_steps, self.max_calls = max_steps, max_calls
        self.failure_detail = failure_detail
        self.detail = getattr(framework, "feedback_detail", "generic")
        self.allow_action_inspection = allow_action_inspection

        self.state = self.oracle.initial_state()
        self.notes = stated_notes(texts["agent_problem.pddl"])   # the scenario's words, kept in every state file
        self.hidden = {a for a in self.oracle.problem.init - self.agent.problem.init if self._in_vocab(a)}
        self.trace: list[dict] = []
        self.s = {  # statistics
            "framework_calls": 0, "steps_executed": 0, "steps_ok": 0, "steps_failed": 0,
            "step_fail_kinds": {}, "plans_submitted": 0, "replans": 0,
            "observations": {"atom": 0, "object": 0, "action": 0, "invalid": 0},
            "invalid_responses": 0, "first_failure_step": None, "executed_plan": [],
        }

    # ----------------------------------------------------------------- visibility
    def _in_vocab(self, a) -> bool:
        return a[0] in self.agent.domain.predicates and all(x in self.agent.objects for x in a[1:])

    def visible(self, state=None) -> frozenset:
        state = self.state if state is None else state
        return frozenset(a for a in state if self._in_vocab(a) and a not in self.hidden)

    def state_pddl(self) -> str:
        p = self.agent.problem
        return P.write_problem(p.name, p.domain_name, p.objects, self.visible(), p.goal, notes=self.notes)

    def _explain_failure(self, name, r: P.StepResult) -> tuple[str, bool]:
        """Returns (message, any_hidden_cause)."""
        if self.failure_detail == "none":
            return f"action '{name}' could not be executed", True
        agent_act = self.agent.domain.actions.get(name)
        known = {P.to_str(c) for c in _flatten_and(agent_act.pre)} if agent_act else set()
        named, masked = [], 0
        for clause, b in r.failed_clauses:
            preds, atoms = set(), set()
            _formula_preds_atoms(clause, b, preds, atoms)
            if self.failure_detail == "full" or (P.to_str(clause) in known
                                                 and preds <= set(self.agent.domain.predicates)
                                                 and not (atoms & self.hidden)):
                named.append(P.to_str(clause, b))
            else:
                masked += 1
        parts = []
        if named:
            parts.append("these conditions were not met: " + ", ".join(named))
        if masked:
            parts.append(f"{masked} condition(s) you did not know about were not met")
        return f"action '{name}' could not be executed: " + "; ".join(parts), masked > 0

    # ----------------------------------------------------------------- observations
    def _observe_for_framework(self, q: str) -> Observation:
        before = self.s["observations"]["invalid"]
        o = self.observe(q)
        if self.detail == "generic" and self.s["observations"]["invalid"] > before:
            return Observation(q, "unknown", None)       # no reason given
        return o

    def observe(self, q: str) -> Observation:
        q = q.strip()
        obs = self.s["observations"]
        if q.lower().startswith("action:"):
            name = q.split(":", 1)[1].strip().lower()
            if not self.allow_action_inspection:
                obs["invalid"] += 1
                return Observation(q, "action inspection is disabled in this run")
            act = self.oracle.domain.actions.get(name)
            obs["action"] += 1
            return Observation(q, action_pddl(act) if act else f"there is no action called '{name}'")
        if q.startswith("("):
            try:
                atom = P.parse_atom(q)
            except P.PDDLError as e:
                obs["invalid"] += 1
                return Observation(q, f"cannot parse query: {e}")
            if atom[0] not in self.oracle.domain.predicates:
                obs["invalid"] += 1
                return Observation(q, f"'{atom[0]}' is not something that can be observed in this world")
            params = self.oracle.domain.predicates[atom[0]]
            args = list(atom[1:])
            if len(args) != len(params):
                obs["invalid"] += 1
                return Observation(q, f"cannot answer: '{atom[0]}' takes {len(params)} argument(s) "
                                      f"({' '.join(t for _, t in params) or 'none'}), not {len(args)}")
            for a, (_, t) in zip(args, params):
                if a not in self.oracle.objects:
                    obs["invalid"] += 1
                    return Observation(q, f"cannot answer: there is no object called '{a}'")
                if not self.oracle.domain.is_subtype(self.oracle.objects[a], t):
                    obs["invalid"] += 1
                    return Observation(q, f"cannot answer: '{a}' is a {self.oracle.objects[a]}, "
                                          f"'{atom[0]}' needs a {t} there")
            obs["atom"] += 1
            val = atom in self.state
            self.hidden.discard(atom)
            return Observation(q, "true" if val else "false", val)
        name = q.lower()
        if name not in self.oracle.objects:
            obs["invalid"] += 1
            return Observation(q, f"there is no object called '{q}'")
        obs["object"] += 1
        facts = sorted(a for a in self.state if name in a[1:])
        for a in facts:
            self.hidden.discard(a)
        txt = ", ".join(P.atom_str(a) for a in facts) or "(no true facts)"
        return Observation(q, f"{name} is a {self.oracle.objects[name]}. True facts: {txt}. Everything else is false.")

    # ----------------------------------------------------------------- main loop
    def _call(self, fn, arg):
        self.s["framework_calls"] += 1
        t = time.time()
        resp = fn(arg)
        self.trace.append({"event": "response", "type": type(resp).__name__,
                           "data": asdict(resp) if hasattr(resp, "__dataclass_fields__") else repr(resp),
                           "seconds": round(time.time() - t, 3)})
        return resp

    def _fb(self, kind, **kw) -> Feedback:
        fb = Feedback(kind=kind, problem_pddl=self.state_pddl(), step_index=self.s["steps_executed"],
                      calls_left=self.max_calls - self.s["framework_calls"],
                      steps_left=self.max_steps - self.s["steps_executed"], **kw)
        self.trace.append({"event": "feedback", "kind": kind, "step": fb.step, "success": fb.success,
                           "message": fb.message, "added": fb.added, "deleted": fb.deleted,
                           "observations": [asdict(o) for o in fb.observations]})
        return fb

    def run(self) -> dict:
        t0 = time.time()
        task = Task(self.pid, *self.agent_text)
        pending: list[str] = []
        empty_streak = invalid_streak = 0
        end, error = None, None
        try:
            resp = self._call(self.fw.start, task)
            while end is None:
                if self.s["framework_calls"] > self.max_calls:
                    end = "call_budget"
                    break
                if isinstance(resp, Plan):
                    self.s["plans_submitted"] += 1
                    if self.s["plans_submitted"] > 1:
                        self.s["replans"] += 1
                    pending = list(resp.steps)
                elif isinstance(resp, Continue):
                    pass
                elif isinstance(resp, Observe):
                    answers = [self._observe_for_framework(q) for q in resp.queries]
                    resp = self._call(self.fw.on_feedback, self._fb("observation", observations=answers,
                                                                    remaining_plan=list(pending)))
                    continue
                elif isinstance(resp, Done):
                    end = "claimed_done"
                    break
                elif isinstance(resp, Unsolvable):
                    end = "claimed_unsolvable"
                    break
                elif isinstance(resp, GiveUp):
                    end = "gave_up"
                    break
                else:
                    self.s["invalid_responses"] += 1
                    invalid_streak += 1
                    if invalid_streak >= 3:
                        end = "invalid_responses"
                        break
                    resp = self._call(self.fw.on_feedback, self._fb(
                        "invalid_response", message=f"unrecognised response {resp!r}; return a Plan, "
                                                    "Continue, Observe, Done, Unsolvable or GiveUp",
                        remaining_plan=list(pending)))
                    continue
                invalid_streak = 0

                if not pending:
                    empty_streak += 1
                    if empty_streak >= 2:
                        end = "plan_exhausted"
                        break
                    resp = self._call(self.fw.on_feedback, self._fb(
                        "plan_empty", message="no steps are left in your plan and the goal has not been "
                                              "confirmed; send a new Plan, Observe, Done or Unsolvable"))
                    continue
                empty_streak = 0

                if self.s["steps_executed"] >= self.max_steps:
                    end = "step_budget"
                    break
                step = pending.pop(0)
                fb = self.execute(step, pending)
                if self.oracle.goal_reached(self.state):
                    end = "goal_reached"
                    break
                resp = self._call(self.fw.on_feedback, fb)
        except Exception as e:
            infra = isinstance(e, ImportError) or type(e).__module__.split(".")[0] in ("openai", "httpx", "httpcore")
            end = "infrastructure_error" if infra else "framework_error"   # LLM service / set-up, not the framework
            error = f"{type(e).__name__}: {e}\n{traceback.format_exc()}"

        return self._result(end, error, time.time() - t0)

    def execute(self, step: str, pending: list[str]) -> Feedback:
        self.s["steps_executed"] += 1
        before = self.visible()
        try:
            name, args = P.parse_step(step, strict=self.syntax == "strict")
            r = self.oracle.apply(self.state, name, args)
        except P.PDDLError as e:
            name, r = None, P.StepResult(False, self.state, "syntax_error", str(e))
        if r.ok:
            self.state = r.state
            self.hidden -= (r.added | r.deleted)
            self.s["steps_ok"] += 1
            self.s["executed_plan"].append(P.step_str(name, args))
            after = self.visible()
            detailed = self.detail != "generic"   # generic: the new state only, no computed diff
            return self._fb("step_result", step=step, success=True, message=f"{step} succeeded",
                            added=[P.atom_str(a) for a in sorted(after - before)] if detailed else [],
                            deleted=[P.atom_str(a) for a in sorted(before - after)] if detailed else [],
                            remaining_plan=list(pending))
        kind = r.error_kind
        if kind == "precondition":
            msg, hidden_cause = self._explain_failure(name, r)
            kind = "precondition_hidden" if hidden_cause else "precondition_known"
        else:
            msg = f"{step} failed: {r.message}"
        if self.detail == "generic":          # the kind is still recorded for the report, not told
            msg = f"{step} failed"
        self.s["steps_failed"] += 1
        self.s["step_fail_kinds"][kind] = self.s["step_fail_kinds"].get(kind, 0) + 1
        if self.s["first_failure_step"] is None:
            self.s["first_failure_step"] = self.s["steps_executed"]
        return self._fb("step_result", step=step, success=False, message=msg, remaining_plan=list(pending))

    def _result(self, end, error, seconds) -> dict:
        solvable = self.meta.get("validation", {}).get("info", {}).get("oracle_search", "found") != "unsolvable" \
            and bool(self.meta.get("solvable", True))
        goal = self.oracle.goal_reached(self.state)
        if solvable:
            correct = goal
        else:
            correct = end == "claimed_unsolvable"
        if end == "claimed_done" and not goal:
            end = "claimed_done_goal_not_met"
        if end == "claimed_unsolvable" and solvable:
            end = "wrong_unsolvable_claim"
        quality = [(q, self.oracle.holds(P.parse_sexpr(q), self.state)) for q in self.meta.get("quality_checks") or []]
        # the planner's plan is not always the shortest (FF and lama-first are not optimal):
        # use the hand-written gold plan when it is shorter
        plans = [x for x in (self.meta.get("validation", {}).get("info", {}).get("oracle_plan"),
                             self.meta.get("gold_plan")) if x]
        shortest = min(plans, key=len) if plans else None
        try:
            fw_stats = self.fw.stats() or {}
        except Exception:
            fw_stats = {}
        if hasattr(self.fw, "end"):
            try:
                self.fw.end({"end_reason": end, "correct": correct})
            except Exception:
                pass
        return {
            "problem_id": self.pid, "framework": getattr(self.fw, "name", type(self.fw).__name__),
            "solvable": solvable, "end_reason": end, "correct": correct, "goal_reached": goal,
            "recovered": goal and self.s["steps_failed"] > 0,
            **{k: v for k, v in self.s.items()},
            "plan_length": self.s["steps_ok"],
            "shortest_plan_length": len(shortest) if shortest is not None else None,
            "quality_passed": sum(ok for _, ok in quality), "quality_total": len(quality),
            "feedback_detail": self.detail, "quality": quality, "framework_stats": fw_stats, "seconds": round(seconds, 2),
            "error": error, "final_state": sorted(P.atom_str(a) for a in self.state),
            "trace": self.trace,
        }
