"""Goal sessions and the execution loop.

Once per problem, before anything else: the affordances of every object and location (Agent.affordances). They are saved
and every plan uses them; they are never asked for again.

The loop for one goal (achieve):
  plan     1. the LLM writes the plan in plain language, with what should be seen after each step
           2. the LLM turns it into JSON calls of the framework's own functions (plan_tools), which are checked; a wrong
              call is fixed alone, and a plan that no function can carry out is written again in words
  run      one step at a time in the world; after each, what is seen is compared with what the plan expects
  recover  a failed step, a check that differs, a failed subgoal, or a finished plan without the goal: learn from it,
           repair what the robot knows, and plan again in words

There is no classical planner. A reach_state step opens a child session, which plans its small goal the same way.

The benchmark talks to the framework one response at a time. The loop is a generator: it yields a response (Plan,
Continue, Observe, ...) and receives the harness's feedback.
"""
from __future__ import annotations

import itertools
import os

from bench import pddl as P
from bench.agent_utils import KNOWLEDGE_NOTE
from bench.protocol import Continue, Done, GiveUp, Observation, Observe, Plan, Unsolvable

from . import monitor
from .compact import Entries, clip, facts_line, false_facts, one_line, plain
from .llm_manager import Function, LLMManager
from .memory import Config, WorkingMemory
from .model import Model, conjuncts, is_literal, lit_str, literal_parts
from .llm_manager import NoRoom
from .plan_tools import AlreadyTried, CannotExpress, PlanTools, plan_part, word_steps
from .recovery import RecoveryManager, gather
from .steps import ActStep, ContinuePlanning, GoalStep, LookStep

DEFAULTS = {
    "llm_attempts": 3,             # LLM answers per question (the first, plus fixes after rejection)
    "call_attempts": 5,            # answers per plan in words when turning it into calls (the first, plus corrections)
    "plan_attempts": 3,            # plans in words per planning round (a new one if no function can carry it out)
    "max_depth": 2,                # sessions below this depth may not open subgoals (reach_state)
    "goal_recoveries": 3,          # goal-level recoveries per session (generalFailurePolicy maximumAttempts)
    "continue_planning": 10,       # continue_planning replans per session
    "look": True,                  # looking at objects (photo questions) is available
    "knowledge_limit": 15,
    "min_calls_left": 3,           # stop before the harness's call budget runs out
    "root_until_budget": True,     # the root goal keeps recovering until the budget is spent; it stops after
                                   # goal_recoveries recoveries in a row that tried nothing in the world
    # the model's context window (input and output together), and how much of it is kept free for the answer. Raise
    # answer_tokens for a model that thinks before it answers. Also set by OBSERVING_CONTEXT_TOKENS and
    # OBSERVING_ANSWER_TOKENS in the environment.
    "context_tokens": int(os.environ.get("OBSERVING_CONTEXT_TOKENS", 8192)),
    "answer_tokens": int(os.environ.get("OBSERVING_ANSWER_TOKENS", 2000)),
    "min_answer_tokens": 600,
    "precondition_rounds": 2,        # observations asked before a step whose preconditions depend on facts not known        # turning a plan into calls is not asked if the prompt leaves less for the answer
    "event_log": True,             # session events and every LLM answer, in framework_stats["events"]
}


ATTEMPT_TOKENS, EVENT_TOKENS = 170, 45       # the most room one attempt, one event takes in a prompt


class Session:
    _ids = itertools.count(1)

    def __init__(self, agent, goal, parent=None):
        self.agent, self.goal, self.parent = agent, goal, parent
        self.gid = next(Session._ids)
        self.depth = 0 if parent is None else parent.depth + 1
        self.world = parent.world if parent is not None else agent.memory.root_world
        self.steps: list = []
        self.next_setup = None
        self.report = None
        self.history: list[str] = []
        self.tried: list[str] = []    # the plans run for this goal and how each ended
        self.idea = ""                # the IDEA and CORE lines of the plan being run (the method)
        self.core = ""

    # -------------------------------------------------------------------- what it is about
    def own_goal_literals(self) -> list[str]:
        return [lit_str(*literal_parts(c)) for c in conjuncts(self.goal) if is_literal(c)]

    def goal_literals(self) -> set:
        out, s = set(), self
        while s is not None:
            out |= set(s.own_goal_literals())
            s = s.parent
        return out

    def log(self, event: str):
        self.history.append(event)
        self.agent.events.append(f"[goal {self.gid}] {event}")

    def recent(self, n: int) -> list[str]:
        return self.history[-n:]


class Stop(Exception):
    """The episode's budget is spent: end with GiveUp."""


class Agent:
    def __init__(self, llm, task, config: dict | None = None):
        self.cfg = {**DEFAULTS, **(config or {})}
        self.task = task
        self.model = Model(task.domain_pddl, task.problem_pddl)
        self.llm = LLMManager(llm, KNOWLEDGE_NOTE, self.cfg["context_tokens"], self.cfg["answer_tokens"])
        self.memory = WorkingMemory(self.model, Config(knowledge_limit=self.cfg["knowledge_limit"]))
        self.recovery = RecoveryManager(self)
        self.fb = None
        self.events: list[str] = []
        if self.cfg["event_log"]:
            self.llm.events = self.events
        self.executed: list[str] = []
        self.state_history: dict[str, list[str]] = {}
        self.checked_at: dict[str, int] = {}       # fact -> the number of the check that looked at it last
        self.affordances = ""
        self.tried_steps: set = set()     # (state, action) pairs run so far
        self.impossible: dict = {}        # subgoal states found impossible -> the record of why
        self.never_run: set = set()       # steps known to be impossible, already in working memory
        self.seen_objects: dict = {}
        self.stats = {"recoveries": 0, "checks": 0, "check_mismatches": 0, "tests": 0, "tests_refuted": 0,
                      "looks": 0, "subgoals": 0, "plans": 0, "steps_run": 0}

    # ================================================================================== talking to the harness
    def act(self, step: ActStep, ahead: list[str], note: str = ""):
        """Runs one step. ahead: the next act steps of the same plan, sent along so the harness keeps them pending."""
        self._budget()
        call = step.call()
        if self.fb is not None and self.fb.remaining_plan and self.fb.remaining_plan[0] == call:
            fb = yield Continue(note)
        else:
            fb = yield Plan([call] + ahead, note)
        self._update(fb)
        self.stats["steps_run"] += 1
        self.executed.append(f"{call}: {'ok' if fb.success else 'FAILED'}")
        return fb

    def observe(self, queries: list[str], note: str = ""):
        """Generator: answers for the queries. A fact whose value the robot already knows (seen, or observed before)
        is answered from what it sees, and an object looked at since the last step from what was seen then: only the
        rest is asked, so an observation is a call to the world only when it can tell something new."""
        out, ask = {}, []
        for q in dict.fromkeys(queries):
            if q.startswith("("):
                try:
                    atom = P.parse_atom(q)
                except P.PDDLError:
                    ask.append(q)
                    continue
                if self.model.is_known(atom):
                    v = atom in self.model.visible
                    out[q] = Observation(q, "true" if v else "false", v)
                    continue
            elif q in self.seen_objects and self.seen_objects[q][0] == self.stats["steps_run"]:
                out[q] = self.seen_objects[q][1]
                continue
            ask.append(q)
        if not ask:
            return out
        self._budget()
        fb = yield Observe(ask, note)
        self._update(fb)
        for o in fb.observations:
            out[o.query] = o
            if o.value is not None:
                try:
                    self.model.observed(P.parse_atom(o.query), o.value)
                except P.PDDLError:
                    pass
            elif not o.query.startswith("(") and "True facts" in (o.answer or ""):
                self.model.observed_object(o.query)
                self.seen_objects[o.query] = (self.stats["steps_run"], o)
        return out

    # ================================================================================== trying a step
    def try_step(self, s: Session, step: ActStep, ahead: list[str], note: str):
        """Generator: runs an action. Its preconditions are checked against belief first: facts never seen are
        observed (a call, not a step); a step known not to be able to run is not executed, and is skipped if what it
        would do already holds. Returns (ok, message, executed)."""
        if step.name == "moveto" and step.args and self.model.known_value(("actor-at", step.args[0])) is True \
                and self._changes_nothing(step):
            s.log(f"{step.call()} skipped: the robot is there already")      # 4: a move that changes nothing
            self.tried_steps.add((self.model.changing_state(), step.call()))     # it counts as tried from here
            return True, "already holds", False
        blocked = self.model.blocked_by(step.name, step.args)
        for _ in range(self.cfg["precondition_rounds"]):
            unknown = [] if blocked else self.model.unknown_in_precondition(step.name, step.args)
            if not unknown:
                break
            # it may fail on facts the robot has never seen: asking costs a call, a failed step a step and a call.
            # Each round asks what settles the cheapest way the preconditions could hold.
            yield from self.observe(sorted(P.atom_str(a) for a in unknown)[:40],
                                    f"before {step.call()}: are its preconditions met?")
            blocked = self.model.blocked_by(step.name, step.args)
        if blocked:
            add, _ = self._effects(step)
            if add and all(a in self.model.belief() for a in add):
                s.log(f"{step.call()} skipped: what it does already holds")
                return True, "already holds", False
            self.stats["blocked_by_model"] = self.stats.get("blocked_by_model", 0) + 1
            self.executed.append(f"{step.call()}: not executed (its preconditions are known to be false)")
            return False, (f"not executed: the robot knows these preconditions of {step.call()} do not hold: "
                           + ", ".join(plain(c) for c in blocked)), False
        step.predicted = self.model.predicted(step.name, step.args)
        step.belief_before = self.model.belief()
        step.before = {a: self.model.known_value(a) for a, _ in step.expect}
        self.tried_steps.add((self.model.changing_state(), step.call()))
        fb = yield from self.act(step, ahead, note)
        return fb.success, fb.message or "", True

    def _changes_nothing(self, step: ActStep) -> bool:
        """Whether the model predicts that the step changes no fact."""
        pred = self.model.predicted(step.name, step.args)
        if pred is None:
            return False
        belief = self.model.belief()
        return pred[0] <= belief and not (pred[1] & belief)

    def _effects(self, step: ActStep):
        pred = self.model.predicted(step.name, step.args)
        if pred is not None:
            return pred
        return {a for p, a in step.eff if p}, {a for p, a in step.eff if not p}

    def _update(self, fb):
        self.fb = fb
        self.model.update_visible(fb.problem_pddl)

    def _budget(self):
        if self.fb is not None and (self.fb.steps_left <= 0 or self.fb.calls_left <= self.cfg["min_calls_left"]):
            raise Stop("the step or call budget is spent")

    # ================================================================================== the episode
    def run(self):
        self.affordances, _ = self.llm.call(Function.DESCRIBE_OBJECTS, {     # the only time it is asked
            "problem": self.model.problem_pddl(), "domain": self.model.domain_pddl()})
        root = Session(self, self.model.goal)
        try:
            ok = yield from self.achieve(root)
        except Stop as e:
            self.memory.on_goal_finished(False)
            yield GiveUp(str(e))
            return
        self.memory.on_goal_finished(ok)
        last = root.history[-1] if root.history else ""
        if ok:
            yield Done("the goal holds")
        elif root.next_setup and root.next_setup.get("give_up"):
            yield Unsolvable(root.next_setup["give_up"])          # recovery concluded the goal cannot be achieved
        else:
            yield GiveUp(last or "out of recoveries")              # tried and failed: no claim

    # ================================================================================== one session
    def achieve(self, s: Session):
        """Generator: runs a session until its goal holds (True) or it gives up (False)."""
        goal_recoveries = continues = idle = 0
        last_calls = None
        while True:
            if s.next_setup and s.next_setup.get("give_up"):
                s.log("giving up: " + s.next_setup["give_up"])
                return False
            steps = self.make_plan(s)
            if steps is None:
                outcome = "failed"
                gather(self, s, "planning", [s.history[-1] if s.history else "no plan was found"], "goal",
                       info="no valid plan was found for this goal")
            elif not steps:
                return True
            else:
                s.steps = steps
                outcome = yield from self.run_plan(s)
            if outcome == "done":
                holds, unmet = yield from self.verify_goal(s)
                if holds:
                    return True
                why = self.goal_verification(s)
                gather(self, s, "the plan", [f"the plan ran, but these goal conditions do not hold: {unmet}"]
                       + ([why] if why else []), "goal")
            elif outcome == "continue":
                continues += 1
                s.tried.append(self.method_text(s, steps) + " -> done, the goal not reached yet")
                if continues > self.cfg["continue_planning"]:
                    s.log("too many continue_planning replans")
                    return False
                s.next_setup = {"guidance": "The exploration part of the plan finished. "
                                            "Plan the next part from what is observed now."}
                continue
            # a failure that needs recovery (s.report is set)
            if steps:
                s.tried.append(self.method_text(s, steps) + " -> " + s.report.summary(brief=True))
            goal_recoveries += 1
            if s.parent is None and self.cfg["root_until_budget"]:
                calls = self.fb.calls_left if self.fb is not None else None
                idle = idle + 1 if calls == last_calls else 0
                last_calls = calls
                if idle >= self.cfg["goal_recoveries"]:
                    s.log("goal recoveries exhausted: the last ones tried nothing in the world")
                    return False
            elif goal_recoveries > self.cfg["goal_recoveries"]:
                s.log("goal recoveries exhausted")
                return False
            yield from self.recovery.recover(s)

    def run_plan(self, s: Session):
        """Generator: runs the installed plan. Returns "done", "continue", or "failed" (s.report set)."""
        i = 0
        while i < len(s.steps):
            step = s.steps[i]
            if isinstance(step, ContinuePlanning):
                s.log("continue_planning reached")
                return "continue"
            if isinstance(step, GoalStep):
                self.stats["subgoals"] += 1
                child = Session(self, step.goal, parent=s)
                child.log(f"subgoal of goal {s.gid}: {P.to_str(step.goal)}")
                step.belief_before = self.model.belief()
                ok = yield from self.achieve(child)
                s.world = child.world.live_ancestor()
                if not ok:
                    gather(self, s, f"subgoal {P.to_str(step.goal)}", [self.record_subgoal_failure(s, child)],
                           "subgoal", i)
                    return "failed"
            elif isinstance(step, LookStep):
                yield from self.look(step.obj, step.question, f"plan step {i} of goal {s.gid}")
            elif isinstance(step, ActStep):
                ahead = [x.call() for x in itertools.takewhile(lambda x: isinstance(x, ActStep), s.steps[i + 1:])]
                ok, msg, executed = yield from self.try_step(s, step, ahead, f"goal {s.gid}, step {i}")
                if ok and not executed:          # skipped: what it does already holds, nothing to check
                    i += 1
                    continue
                if not ok:
                    self.step_failed(s, i, step, msg, executed)
                    return "failed"
            if isinstance(step, (ActStep, GoalStep)):
                passed = yield from self.check(s, i)
                if not passed:
                    return "failed"
                approved = self.memory.approve_pending(s.gid, f"check after step {i} passed")
                if approved:
                    s.log("approved " + ", ".join(f"W{w.id}" for w in approved))
            i += 1
        return "done"

    def record_subgoal_failure(self, parent: Session, child: Session) -> str:
        """Documents why a subgoal failed, from what the framework knows: what the domain and the robot's knowledge
        prove, what recovery concluded (its own words, marked as such), and the methods tried. A subgoal shown or
        concluded impossible is recorded as impossible: plans may not ask for it again. Returns the record."""
        goal = P.to_str(child.goal)
        proof = []
        for c in conjuncts(child.goal):
            if is_literal(c):
                pos, atom = literal_parts(c)
                if pos:
                    proof += self.model.unreachable(atom)
        gave_up = (child.next_setup or {}).get("give_up", "")
        if proof:
            status = "IMPOSSIBLE (shown from the domain and what the robot knows)"
        elif gave_up:
            status = "IMPOSSIBLE (concluded by recovery, not proven)"
        else:
            status = "FAILED (not shown impossible: the attempts ran out)"
        parts = [f"subgoal {goal}: {status}."]
        if proof:
            parts.append("Why: " + "; ".join(proof) + ".")
        if gave_up:
            parts.append("Recovery's reason: " + gave_up)
        if child.tried:
            parts.append("Methods tried: " + " || ".join(clip(one_line(x), 40, True) for x in child.tried[-4:]))
        if parent is not None:
            parts.append(f"This rules out only the ways to {P.to_str(parent.goal)} that need {goal}; it does not "
                         f"show that {P.to_str(parent.goal)} is impossible.")
        record = " ".join(parts)
        if proof or gave_up:
            self.impossible[goal] = record
        self.memory.lesson(P.to_str(parent.goal) if parent else goal, f"subgoal {goal} failed", record,
                           {x.replace("(not ", "").strip("()").split()[0] for x in child.own_goal_literals()})
        child.log("recorded: " + record)
        return record

    def step_failed(self, s: Session, i: int, step: ActStep, message: str, executed: bool):
        """The failure report for a failed action: diagnosed if it ran, since nothing the robot knew was in the way."""
        exp = [f"{lit_str(p, a)}: believed {'true' if self.model.known_value(a) else 'not known to be true'}"
               for p, a in step.pre]
        if executed:
            diagnosis = self.diagnose(s, step, message)
            info = ("Diagnosis of the failure:\n" + clip(diagnosis, 350)) if diagnosis else ""
        else:
            info = "the step was not executed: the robot knows some of its preconditions are false"
        gather(self, s, step.call(), [plain(message)] if message else [], "step", i, info=info, expected_actual=exp)

    # ================================================================================== planning
    def make_plan(self, s: Session):
        """The next plan: in words with its expected observations, then as function calls. [] if the goal holds,
        None if no valid plan came out."""
        setup, s.next_setup = s.next_setup, None
        if self.model.holds(s.goal):
            s.log("the goal already holds")
            return []
        self.stats["plans"] += 1
        slots = {"goal": P.to_str(s.goal), "affordances": self.affordance_entries(), "domain": self.model.domain_pddl(),
                 "problem": self.model.problem_pddl(s.goal), "knowledge": self.knowledge_text(s),
                 "tried": Entries(self.tried_texts(s), "(nothing yet)",
                                  least=35, middle=True),
                 "guidance": self.guidance(s, setup), "feedback": ""}
        thread = None
        for _ in range(self.cfg["plan_attempts"]):
            words, thread = self.llm.call(Function.DRAFT_PLAN, slots, thread)
            part = plan_part(words)
            if part is None or not word_steps(part):
                s.log("the answer has no numbered steps after PLAN:")
                slots["feedback"] = ("There are no numbered steps after PLAN: in your answer. Follow the output format: "
                                     "IDEA and CORE in one or two sentences, then PLAN: and the numbered steps.")
                continue
            try:
                steps = self.tool_calls(s, part)
            except AlreadyTried as e:
                s.log(f"the plan repeats what did not work: {e}")
                slots["feedback"] = f"This plan cannot be used: {e}\nWrite a plan with a different idea."
                continue
            except CannotExpress as e:
                s.log(f"the plan goes back to be corrected: {e}")
                slots["feedback"] = (f"The idea may be good, but the plan has a problem: {e}\nKeep the idea and correct "
                                     "only what the problem is about, for example by adding a missing step or doing one "
                                     "step in another way. Change the idea only if the problem makes it impossible. "
                                     "Give the whole corrected plan.")
                continue
            s.idea, s.core = line_after(words, "IDEA:"), line_after(words, "CORE:")
            s.log("plan: " + "; ".join(x.text() for x in steps))
            return steps
        s.log("no valid plan was found: " + slots["feedback"].replace("\n", " "))
        return None

    def tool_calls(self, s: Session, words: str) -> list:
        """The plan in words as steps: the LLM answers with JSON calls, the framework calls its functions. Raises
        CannotExpress if that does not work out."""
        tools = PlanTools(self.model, words, s.goal_literals(), self.tried_steps if s.parent is None else None,
                          s.depth < self.cfg["max_depth"], self.cfg["look"], self.impossible)
        slots = {"goal": P.to_str(s.goal), "plan": words, "functions": tools.describe(),
                 "domain": self.model.domain_pddl(), "problem": self.model.problem_pddl(s.goal), "feedback": ""}
        errors = []
        for n in range(self.cfg["call_attempts"]):
            tools.lenient = n == self.cfg["call_attempts"] - 1       # better tried than thrown away
            try:
                js, _, _ = self.llm.call_json(Function.MAKE_TOOL_CALLS, slots, min_answer=self.cfg["min_answer_tokens"])
            except NoRoom as e:
                raise CannotExpress(f"it is too long to be turned into actions ({e}): write it again shorter, "
                                    "one short line for each step and each EXPECT")
            errors = tools.receive(js) or tools.run()
            for call, why in tools.never_run.items():          # remembered, so later plans do not try it again
                if call not in self.never_run:
                    self.never_run.add(call)
                    self.memory.lesson(P.to_str(s.goal), "refused while planning",
                                       f"{call} can never run: it needs {why}, known to be false, and no action "
                                       "makes that true", {call.strip("()").split()[0]})
            never = [e for e in errors if "it can never run" in e]
            if never:                    # no other calls can change that: the plan itself must change
                s.log("calls refused: " + "; ".join(errors))
                raise CannotExpress("; ".join(never))
            if not errors:
                if tools.dropped:
                    s.log("expected facts the domain does not have, left out: " + ", ".join(tools.dropped))
                if tools.dropped_hidden:
                    self.stats["hidden_dropped"] = self.stats.get("hidden_dropped", 0) + len(tools.dropped_hidden)
                    s.log("hidden effects for steps with no HIDDEN line, not tested: " + "; ".join(tools.dropped_hidden))
                return tools.steps
            s.log("calls refused: " + "; ".join(errors))
            slots["feedback"] = "The calls so far:\n" + (tools.render() or "(none)") + "\n\nProblems:\n- " \
                + "\n- ".join(errors) + ('\n\nAnswer with a JSON array of the corrected calls only; the others are '
                                         'kept. Add "call": <number> to each, the number of the call it replaces. '
                                         'Several calls with the same number replace it in that order (repeat the '
                                         'call itself to add one before it). To drop a call, use {"call": <number>, "tool": '
                                         '"remove"}.')
        raise CannotExpress("it could not be turned into valid actions: " + "; ".join(errors))

    @staticmethod
    def method_text(s: Session, steps) -> str:
        """An entry of ALREADY TRIED: the method (idea and core) and the steps that carried it out."""
        head = f"idea: {clip(s.idea, 45)}" if s.idea else ""
        if s.core:
            head += f" (core: {clip(s.core, 25)})"
        plan = "; ".join(x.text() for x in steps)
        return f"{head} | steps: {plan}" if head else plan

    def guidance(self, s: Session, setup) -> Entries:
        """What the last recovery said, and for a subgoal what it is for."""
        out = [(setup or {}).get("guidance", "")]
        if s.parent is not None:
            out.append("This is a small part of a larger goal: " + P.to_str(self.model.goal)
                       + ". Do only what this part needs.")
        return Entries(out, drop=False)

    def affordance_entries(self) -> Entries:
        """The descriptions of the objects and places, one entry each: when room is short all of them get shorter,
        none is left out."""
        entries = []
        for ln in self.affordances.splitlines():
            if not ln.strip():
                continue
            if ln.lstrip().startswith(("- **", "* **", "**")) or not entries:
                entries.append(ln.strip())
            else:
                entries[-1] += " " + ln.strip()              # a description that goes on on the next line
        return Entries(entries, drop=False)

    @staticmethod
    def tried_texts(s: Session) -> list[str]:
        """The ALREADY TRIED entries as the planning prompt shows them."""
        return ["- " + clip(one_line(x), ATTEMPT_TOKENS, True) for x in s.tried]

    def knowledge_text(self, s: Session) -> Entries:
        names = set()
        for st in s.steps:
            if isinstance(st, ActStep):
                names.add(st.name)
            for _, a in st.expected():
                names.add(a[0])
        for lit in s.goal_literals():
            names.add(lit.replace("(not ", "").strip("()").split()[0])
        return Entries(self.memory.relevant(names, self.tried_texts(s)), "(nothing yet)")

    # ================================================================================== checks
    def check(self, s: Session, i: int):
        """Generator: compares what is seen after step i with what the plan expects. True if it is as expected."""
        step = s.steps[i]
        expect = self.expectations(step)
        if not expect and not step.hidden:
            return True
        self.stats["checks"] += 1
        answers = (yield from self.observe([P.atom_str(a) for a, _ in expect],
                                           f"check after step {i} of goal {s.gid}")) if expect else {}
        where = f"goal {s.gid}, after step {i} {step.text()}"
        mismatches = []
        for atom, exp in expect:
            key, exp = P.atom_str(atom), "true" if exp else "false"
            o = answers.get(key)
            actual = None if o is None or o.value is None else ("true" if o.value else "false")
            self._record(key, f"{where}: expected {exp}, observed {actual or 'nothing'}")
            if actual is not None:
                self.memory.record_evidence(atom[0], actual == exp)
                if actual != exp:
                    mismatches.append((key, exp, actual))
        self.memory.mark_exercised({step.name} if isinstance(step, ActStep) else {a[0] for _, a in step.expected()})
        if mismatches:
            self.stats["check_mismatches"] += 1
            reasons = [f"{k}: expected {e}, observed {a}" for k, e, a in mismatches]
            learned, replan = self.learn_from_mismatch(s, step, mismatches)
            if not replan:
                s.log(f"check after step {i} differed, but no replan is needed: {learned}")
                return True
            gather(self, s, f"the check after step {i} ({step.text()})", reasons, "check", i,
                   info=("Learned from it: " + learned) if learned else "", expected_actual=reasons)
            return False
        for effect in step.hidden:
            outcome = yield from self.run_test(s, effect, step.text())
            self._record("hidden: " + effect, f"{where}: expected true, test {outcome}")
            if outcome == "refuted":
                gather(self, s, f"the check after step {i} ({step.text()})", [f'"{effect}" did not happen (test)'],
                       "check", i)
                return False
        return True

    def expectations(self, step) -> list:
        """The plan's expected observations after a step. Where the plan slipped on a fact the domain does model (an
        effect of this action, or a fact some action changes but this one does not), the domain's value counts. For
        everything else, such as an (achieved ...) goal, the plan's does: that is what it is trying to bring about."""
        pred = getattr(step, "predicted", None)
        if pred is None:
            return list(step.expect)
        add, dele = pred
        modelled, out = self.model.added_predicates(), []
        for atom, exp in step.expect:
            if atom in add:
                exp = True
            elif atom in dele:
                exp = False
            elif atom[0] in modelled and step.before.get(atom) is not None:
                exp = step.before[atom]
            out.append((atom, exp))
        return out

    def _record(self, key, entry):
        self.state_history.setdefault(key, []).append(entry)
        self.checked_at[key] = self.stats["checks"]

    def checked_history(self) -> list[str]:
        """The facts checked last, each with its newest checks."""
        return [k + ": " + "; ".join(h[-2:]) for k, h in sorted(self.state_history.items(),
                                                                key=lambda kh: self.checked_at.get(kh[0], 0))[-8:]]

    def verify_goal(self, s: Session):
        """Generator: (holds, unmet). Goal literals the belief does not know are observed first."""
        unknown = []
        for c in conjuncts(s.goal):
            if is_literal(c):
                _, atom = literal_parts(c)
                if self.model.known_value(atom) is None:
                    unknown.append(P.atom_str(atom))
        if unknown:
            yield from self.observe(unknown, f"is the goal of goal {s.gid} reached?")
        if self.model.holds(s.goal):
            return True, ""
        unmet = [P.to_str(c) for c in conjuncts(s.goal) if not self.model.holds(c)]
        return False, " ".join(unmet)

    # ================================================================================== tests
    def run_test(self, s: Session, effect: str, after_step: str = "", mismatches: str = ""):
        """Generator: Effect Validation. Tests an effect no observation shows with a short, reversible plan: each step
        is expected to fail (FAILURE, a successful test) or to leave the given facts. Returns confirmed / refuted /
        untested. A step expected to fail that the robot knows cannot run tells nothing: untested."""
        self.stats["tests"] += 1
        plan = monitor.design_test(self, s, effect, after_step, mismatches)
        if plan is None:
            s.log(f"no test for {effect!r}")
            return "untested"
        if not plan.needed:
            s.log(f"test of {effect!r}: not needed (observable)")
            return "confirmed"
        if not plan.steps:
            s.log(f"no test for {effect!r}: the test design gave no steps")
            return "untested"
        test = Session(self, s.goal, parent=s)
        test.log(f"test of {effect!r}: " + "; ".join(st.call() + (" -> FAILURE" if f else "") for st, f in plan.steps))
        outcome = "confirmed"
        for st, expect_fail in plan.steps:
            ok, _, executed = yield from self.try_step(test, st, [], f"test of {effect!r}")
            if expect_fail:
                if not executed:
                    outcome = "untested"
                    break
                if ok:
                    outcome = "refuted"
                    break
                continue
            if not ok:
                outcome = "untested"
                break
            if st.expect:
                answers = yield from self.observe([P.atom_str(a) for a, _ in st.expect], f"test of {effect!r}")
                for a, v in st.expect:
                    o = answers.get(P.atom_str(a))
                    if o is not None and o.value is not None and o.value != v:
                        outcome = "refuted"
                if outcome == "refuted":
                    break
        if outcome == "refuted":
            self.stats["tests_refuted"] += 1
        s.log(f"test of {effect!r}: {outcome}")
        return outcome

    # ================================================================================== looking
    def look(self, obj: str, question: str, context: str):
        """Generator: looks at an object (everything that can be seen of it) and asks the LLM the question about what
        is seen. The answer goes to working memory. Returns the answer."""
        self.stats["looks"] += 1
        answers = yield from self.observe([obj], f"look at {obj}: {question}")
        o = answers.get(obj)
        ans = self.ask_object(obj, question, o.answer if o else "")
        if ans:
            self.memory.observe(f"looked at {obj} ({context}), asked {question!r}: {ans}")
        return ans

    def ask_object(self, obj: str, question: str, seen: str) -> str:
        if not seen:
            return ""
        text, _ = self.llm.call(Function.ASK_OBJECT, {"object": obj, "seen": seen, "question": question})
        return text.strip()

    # ================================================================================== the user's reasoning prompts
    def false_facts_text(self, s: Session) -> Entries:
        """The facts observed to be false, those of the goal first. (The true ones are in the PDDL problem.)"""
        goal = {literal_parts(c)[1] for c in conjuncts(s.goal) if is_literal(c)}
        false = {a for a in self.model.observed_false if a not in self.model.visible}
        false |= {a for a in goal if self.model.known_value(a) is False}
        lines = false_facts(false & goal) + false_facts(false - goal)
        return Entries(lines, "(none observed)", sep=" ", drop=False)

    def history_text(self, s: Session) -> Entries:
        lines = ["- " + clip(one_line(x), EVENT_TOKENS) for x in s.recent(10)]
        return Entries(["- " + x for x in self.memory.relevant(set())] + lines, "(nothing yet)")

    def diagnose(self, s: Session, step: ActStep, message: str) -> str:
        """Failure Diagnosis: possible reasons and workarounds for an action that ran and failed."""
        slots = {"goal": P.to_str(s.goal), "line": step.call(), "message": plain(message) or "(nothing)",
                 "obs": self.false_facts_text(s), "domain": self.model.domain_pddl(),
                 "problem": self.model.problem_pddl(s.goal)}
        text, _ = self.llm.call(Function.DIAGNOSE_FAILURE, slots)
        return text.strip()

    def learn_from_mismatch(self, s: Session, step, mismatches) -> tuple[str, bool]:
        """Observational Learning: a fact about the world learned from a check that differed, kept as a lesson.
        Returns (what was learned, whether the plan must change). NON OBSERVABLE is recorded only: in this benchmark
        every fact of the domain is observed directly, so an observed value is never in doubt."""
        before = getattr(step, "belief_before", None) or self.model.belief()
        lines = []
        for key, exp, act in mismatches:
            lines.append(f"EXPECTED (WRONG): {key} = {exp}")
            lines.append(f"OBSERVED (REALITY): {key} = {act}")
        now = self.model.belief()
        changes = f"became true: {facts_line(now - before) or '(nothing)'}\nstopped being true: " \
                  f"{facts_line(before - now) or '(nothing)'}"
        slots = {"obs": facts_line(before), "line": step.text(), "goal": P.to_str(s.goal),
                 "mismatches": "\n".join(lines), "changes": changes, "false": self.false_facts_text(s)}
        text, _ = self.llm.call(Function.LEARN_FROM_MISMATCH, slots)
        flags, rest = set(), []
        for ln in text.strip().splitlines():
            u = ln.strip().strip("*").strip().upper()
            if u in ("NON OBSERVABLE", "NO REPLAN NEEDED"):
                flags.add(u)
            elif ln.strip():
                rest.append(ln.strip())
        learned = " ".join(rest)
        if learned:
            about = {k.strip("()").split()[0] for k, _, _ in mismatches if k.startswith("(")}
            if isinstance(step, ActStep):
                about.add(step.name)
            self.memory.lesson(P.to_str(s.goal), f"after {step.text()}: " + "; ".join(
                f"expected {k} = {e}, observed {a}" for k, e, a in mismatches), learned, about)
        if "NON OBSERVABLE" in flags:
            s.log("observational learning marked the expectation non-observable")
        return learned, "NO REPLAN NEEDED" not in flags

    def goal_verification(self, s: Session) -> str:
        """Goal Verification: what part of the goal is not achieved, in the LLM's words ('' if it answers DONE)."""
        slots = {"goal": P.to_str(s.goal), "obs": facts_line(self.model.belief()),
                 "false": self.false_facts_text(s), "history": self.history_text(s)}
        text, _ = self.llm.call(Function.VERIFY_GOAL, slots)
        text = one_line(text)
        return "" if text.upper().startswith("DONE") else clip(text, 60)

    # ================================================================================== report
    def report_stats(self) -> dict:
        out = dict(self.stats)
        out.update(self.memory.stats)
        out["prompt_max_tokens"] = dict(self.llm.sizes)      # the longest prompt of each kind, in estimated tokens
        out["prompts_shortened"] = dict(self.llm.shortened)
        out.update({f"llm_{k.lower()}": v for k, v in self.llm.calls.items()})
        out["prompt_files"] = dict(self.llm.used)            # which template file each call was filled from
        out["prompt_unfilled_slots"] = dict(self.llm.unfilled)
        if self.cfg["event_log"]:
            out["events"] = list(self.events)
        return out


def line_after(text: str, label: str) -> str:
    """The rest of the first line starting with label (e.g. "IDEA:"), "" if there is none."""
    for ln in text.splitlines():
        t = ln.strip().lstrip("*").strip()
        if t.upper().startswith(label):
            return t[len(label):].strip().strip("*").strip()
    return ""
