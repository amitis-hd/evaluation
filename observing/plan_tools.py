"""The functions a plan is built with. The LLM answers with JSON naming a function and its arguments; the framework
calls the function here (the same way recovery calls its tools). No tool-calling API is involved.

  act               one action of the domain
  reach_state       a state to reach first; it is planned as its own small goal
  look              look at an object and answer a question; planning goes on with the answer
  continue_planning stop here and plan the rest from what is seen then
  cannot_express    no function fits a step of the plan: the plan is written again in words
  submit_plan       the plan is complete: checks it as a whole

A call that is wrong goes back to the LLM with what is wrong, and only that call is asked for again. If it still cannot
be fixed, the plan goes back to be corrected, not replaced. The calls carry out the plan in words: every step of it needs
a call. An object the plan never names is questioned once. An action that does not seem possible at its place is asked
about until it is fixed or the LLM insists on it ("keep": true). Putting away something the robot holds is never questioned.
"""
from __future__ import annotations

import inspect
import re

from bench import pddl as P

from .compact import clip, count, plain
from .model import Model, conjuncts, is_literal, lit_str, literal_parts, parse_formula
from .steps import ActStep, ContinuePlanning, GoalStep, LookStep, read_expect

FUNCTIONS = """act(step, action, objects, expect, hidden)
    Do one action of the domain. objects: its arguments, in the order of its :parameters ([] if none).
    {"tool": "act", "args": {"step": 1, "action": "puton", "objects": ["cup", "table"], "expect": {"(on cup table)": true, "(holding cup)": false}}}
{reach}{look}continue_planning(step, why)
    Stop here and plan the rest from what is seen then. Only as the last call before submit_plan.
    {"tool": "continue_planning", "args": {"step": 4, "why": "it depends on what is inside"}}
cannot_express(step, why)
    No function fits this step of the plan. Use it alone; the plan is then written again.
    {"tool": "cannot_express", "args": {"step": 2, "why": "no action can melt the wax"}}
submit_plan()
    The plan is complete. Always the last call.
    {"tool": "submit_plan", "args": {}}"""

REACH = """reach_state(step, state, expect, hidden)
    Reach a state when its actions are not clear yet; it is planned as its own small goal. Prefer act.
    {"tool": "reach_state", "args": {"step": 2, "state": "(holding cup)", "expect": {"(holding cup)": true}}}
"""
LOOK = """look(step, object, question)
    Look at an object and answer a question about it. Planning continues with the answer, so calls after it are dropped.
    {"tool": "look", "args": {"step": 3, "object": "box", "question": "is it empty?"}}
"""


class Refused(Exception):
    def __init__(self, errors):
        super().__init__("; ".join(errors))
        self.errors = errors


class CannotExpress(Exception):
    """The plan in words cannot be carried out as it is: one step of it must be corrected."""


class AlreadyTried(CannotExpress):
    """The plan only repeats what did not work: this one does need another idea."""


def hidden_steps(words: str) -> set[int]:
    """The numbers of the plan steps in words that have a HIDDEN line with something in it."""
    out, current = set(), None
    for line in (words or "").splitlines():
        m = re.match(r"^\W*(?:step\s+)?(\d+)\W*[.):]", line, re.I)
        if m:
            current = int(m.group(1))
            continue
        h = re.match(r"^\W*hidden\W*:\s*(.*)$", line, re.I)
        if h and current is not None and h.group(1).strip().strip("*").strip():
            out.add(current)
    return out


IDEA_TOKENS = 100        # the most room the IDEA and the CORE line of a plan take when it is turned into calls
BARE_PLAN_TOKENS = 400   # an answer without PLAN: or CORE: is taken as the plan only up to this size
PLAN_LINE = re.compile(r"(?m)^[\W_]*(PLAN|CORE)[\W_]*:")       # in capitals, as the output format has them


def plan_part(words: str) -> str | None:
    """What turning a plan into calls needs: the IDEA and CORE lines (shortened) and everything from the PLAN: line on
    (from the CORE: line on if there is no PLAN: line). An answer with neither is the plan if it is short, and None if
    it is long: that is reasoning, e.g. cut off before the plan, and numbered lines in reasoning are not plan steps."""
    marks = {m.group(1): m for m in PLAN_LINE.finditer(words or "")}          # the last of each
    m = marks.get("PLAN") or marks.get("CORE")
    if m is None:
        return words if count(words or "") <= BARE_PLAN_TOKENS else None
    head = [f"{k}: {clip(v, IDEA_TOKENS)}" for k, v in (("IDEA", _after(words, "IDEA")), ("CORE", _after(words, "CORE")))
            if v and (k == "IDEA" or m is marks.get("PLAN"))]
    rest = words[m.start():]
    return "\n".join(head + [rest.strip()])


def _after(text: str, label: str) -> str:
    """The rest of the first line that starts with label: ('' if none)."""
    m = re.search(rf"(?im)^[\W_]*{label}[\W_]*:(.*)$", text or "")
    return m.group(1).strip().strip("*").strip() if m else ""


def word_steps(words: str) -> list[int]:
    """The step numbers of a plan in words ('1. Pick up the cup.')."""
    return list(dict.fromkeys(int(m) for m in re.findall(r"(?m)^\W*(?:step\s+)?(\d+)\W*[.):]", words or "", re.I)))


class PlanTools:
    def __init__(self, model: Model, words: str, goals: set, tried: set | None = None, allow_reach: bool = True,
                 allow_look: bool = True, impossible: dict | None = None):
        self.model, self.words, self.goals = model, words, goals
        self.impossible = impossible or {}    # states recorded as impossible (a failed subgoal) -> the record
        self.never_run: dict = {}             # steps refused because they can never run -> why
        self.tried = tried or set()           # (state, action) pairs already run; None or empty: no repeat check
        self.allow_reach, self.allow_look = allow_reach, allow_look
        self.numbers = word_steps(words)
        self.text = " " + _plain(words) + " "
        self.functions = {"act": self.act, "continue_planning": self.continue_planning,
                          "cannot_express": self.cannot_express, "submit_plan": self.submit_plan}
        if allow_reach:
            self.functions["reach_state"] = self.reach_state
        if allow_look:
            self.functions["look"] = self.look
        self.calls: list[dict] = []           # the JSON calls as they stand now
        self.warned: set = set()              # objects already questioned
        self.lenient = False                  # accept actions that do not seem possible yet (the last answer)
        self.dropped: list[str] = []          # expected facts that are not facts of the domain
        self.hidden_numbers = hidden_steps(words)   # plan steps with a HIDDEN line: only these get hidden effects
        self.dropped_hidden: list[str] = []   # hidden effects given for steps without one (not tested)
        self._reset()

    def _reset(self):
        self.steps, self.covered, self.origin = [], set(), []

    def describe(self) -> str:
        return FUNCTIONS.replace("{reach}", REACH if self.allow_reach else "") \
                        .replace("{look}", LOOK if self.allow_look else "")

    # ------------------------------------------------------------------------------- reading and calling
    def receive(self, js) -> list[str]:
        """Takes the LLM's JSON: all calls the first time, then only corrected ones ("call": the number they
        replace; several with one number replace it in order; without "call" they are added at their step, unless they
        are the whole plan again, which replaces everything)."""
        if isinstance(js, dict):
            js = js.get("calls") if isinstance(js.get("calls"), list) else [js]
        if not isinstance(js, list) or not js or not all(isinstance(c, dict) for c in js):
            return ['expected a JSON array of calls: [{"tool": ..., "args": {...}}, ...]']
        numbered = any(_int(c.get("call")) is not None for c in js)
        given = {n for c in js for n in _numbers(_args(c).get("step"))}
        whole, submitted = set(self.numbers) <= given, any(c.get("tool") == "submit_plan" for c in js)
        if not self.calls or (not numbered and (whole or submitted)) \
                or (whole and submitted and len(self.numbers) > 1):
            self.calls = [dict(c) for c in js]             # the first answer, or the whole plan given again
            return []
        replace, add = {}, []
        for c in js:
            n = _int(c.get("call"))
            if n is not None and 1 <= n <= len(self.calls):
                replace.setdefault(n, []).append(c)
            else:
                add.append(c)
        out = []
        for i, old in enumerate(self.calls, 1):
            out += [c for c in replace.get(i, [old]) if c.get("tool") != "remove"]
        for c in add:
            if c.get("tool") == "submit_plan":
                continue
            k = max(_numbers(_args(c).get("step")) or [0])
            at = next((i for i, o in enumerate(out) if o.get("tool") == "submit_plan"
                       or min(_numbers(_args(o).get("step")) or [0]) > k), len(out))
            out.insert(at, c)
        self.calls = [{k: v for k, v in c.items() if k != "call"} for c in out]
        return []

    def run(self) -> list[str]:
        """Calls the functions in order. Returns the errors ([]: self.steps is the plan)."""
        self._reset()
        self.dropped = []
        errors = []
        body = [c for c in self.calls if c.get("tool") != "submit_plan"]
        for i, c in enumerate(self.calls, 1):
            if c.get("tool") == "submit_plan":
                continue
            name = str(c.get("tool", ""))
            f = self.functions.get(name)
            if f is None:
                errors.append(f"call {i}: there is no function {name or '(none given)'}")
                continue
            a = _args(c)
            known = inspect.signature(f).parameters
            missing = [p for p, v in known.items() if v.default is inspect.Parameter.empty and p not in a]
            if missing:
                errors.append(f"call {i}: {name} needs {', '.join(missing)}")
                continue
            if self.steps and isinstance(self.steps[-1], ContinuePlanning):
                errors.append(f"call {i}: nothing can follow continue_planning")
                continue
            before = len(self.steps)
            try:
                f(**{k: v for k, v in a.items() if k in known})
            except Refused as e:
                errors += [f"call {i}: {x}" for x in e.errors]
            except P.PDDLError as e:
                errors.append(f"call {i}: could not read it: {e}")
            self.origin += [i] * (len(self.steps) - before)
            self.covered |= set(_numbers(a.get("step")))
            if self.steps and isinstance(self.steps[-1], LookStep):
                self.steps.append(ContinuePlanning("plan the rest with what was seen"))
                self.covered |= set(self.numbers)
                break
        if not errors:
            try:
                self.submit_plan()
            except Refused as e:
                errors += e.errors
        return errors if errors or body else ["there are no calls"]

    def render(self) -> str:
        import json
        return "\n".join(f"call {i}: {json.dumps(c, separators=(',', ':'))}" for i, c in enumerate(self.calls, 1))

    # ------------------------------------------------------------------------------- the functions
    def act(self, step, action, objects=(), expect=None, hidden=None):
        name = str(action).strip().strip("()").lower()
        if isinstance(objects, str):
            objects = objects.split()
        if not isinstance(objects, (list, tuple)):
            raise Refused(["objects must be a list of names"])
        args = [str(o).strip().lower() for o in objects]
        errs = self.model.check_step(name, args)
        if not errs:
            errs = self._strangers(args, name)
        if not errs:
            errs = [f"it can never run: it needs {x}, which is known to be false and no action can make true"
                    for x in self.model.impossible(name, args)]
            if errs:
                self.never_run[f"({name} {' '.join(args)})"] = "; ".join(self.model.impossible(name, args))
        if errs:
            raise Refused(errs)
        pre, eff = self.model.step_literals(name, args)
        self.steps.append(ActStep(name, args, pre, eff, expect=self._expect(expect), hidden=self._hidden(step, hidden)))

    def reach_state(self, step, state, expect=None, hidden=None):
        e = parse_formula(str(state))
        errs = self.model.check_formula(e)
        parts = conjuncts(e)
        if not errs:
            errs = self._strangers([x for c in parts if is_literal(c) for x in literal_parts(c)[1][1:]])
            if any(is_literal(c) and lit_str(*literal_parts(c)) in self.goals for c in parts):
                errs.append("this state is the goal itself: give the actions that bring it about")
        if not errs:
            text = P.to_str(e)
            if text in self.impossible:
                errs.append(f"this state was already found impossible: {self.impossible[text]}")
            for c in parts:
                pos, atom = literal_parts(c) if is_literal(c) else (False, None)
                why = self.model.unreachable(atom) if pos else []
                if why:
                    errs.append(f"{P.atom_str(atom)} can never be reached: " + "; ".join(why)
                                + ". Use a method that does not need it")
        if errs:
            raise Refused(errs)
        self.steps.append(GoalStep(e, expect=self._expect(expect), hidden=self._hidden(step, hidden)))

    def look(self, step, object, question):                                  # noqa: A002 (the name the LLM uses)
        obj = str(object).strip().lower()
        if obj not in self.model.objects:
            raise Refused([f"there is no object called {obj}"])
        if not str(question).strip():
            raise Refused(["a look needs a question"])
        self.steps.append(LookStep(obj, str(question).strip()))

    def continue_planning(self, step=None, why=""):
        if not self.steps:
            raise Refused(["the plan must do something before continue_planning"])
        self.steps.append(ContinuePlanning(str(why)))
        self.covered |= set(self.numbers)

    def cannot_express(self, step=None, why=""):
        raise CannotExpress(f"step {step} cannot be done with the robot's actions: {why}")

    def submit_plan(self):
        """Checks the plan as a whole: each step of the plan in words has a call; each action can run after the ones
        before it, as far as the robot knows (unless the LLM insists: actions can have effects the domain does not list); and
        the plan does something that was not already tried from the same state."""
        errs = [f'step {n} of the plan has no call: add one with "step": {n}' for n in self.numbers
                if n not in self.covered]
        m, new = self.model.imagined(), False
        for k, st in enumerate(self.steps):
            if not isinstance(st, ActStep):
                new = True
                if isinstance(st, GoalStep):
                    break                                # what else it changes is not known
                continue
            new = new or (m.changing_state(), st.call()) not in self.tried
            blocked = m.blocked_by(st.name, st.args)
            if blocked:
                if not self.lenient and self.calls[self.origin[k] - 1].get("keep") is not True:
                    names = set(st.args) | {x for c in blocked for x in c.replace("(", " ").replace(")", " ").split()}
                    now = [P.atom_str(a) for a in sorted(m.changing_state()) if set(a[1:]) & names]
                    hint = "".join(f" {c} is made true by (moveTo {c[len('(actor-at '):-1]})."
                                   for c in blocked if c.startswith("(actor-at ") and c.count("(") == 1)
                    errs.append(f"call {self.origin[k]}: {st.call()} cannot run at that point: "
                                f"{', '.join(plain(c) for c in blocked)} does not hold "
                                f"(true then: {' '.join(now) or 'nothing'})."
                                f"{hint} Add the missing action before it. Only if "
                                "an earlier step makes it hold in a way the domain does not list, give the call "
                                'again with "keep": true')
                break
            m.imagine(st.name, st.args)
        if errs:
            raise Refused(errs)
        if self.tried and not new:
            raise AlreadyTried("every action of this plan was already tried from the same state and did not reach "
                                "the goal: " + "; ".join(s.text() for s in self.steps))

    # ------------------------------------------------------------------------------- helpers
    def _strangers(self, names, action: str | None = None) -> list[str]:
        """Objects of the problem that the plan in words never names: the calls carry out the plan, not another. Each
        is questioned once. An action that only lets go of something (it needs a fact about the object that is true now
        and ends it, such as holding it) is not questioned: a plan rarely says that hands must be freed first."""
        released = set()
        if action:
            pre, eff = self.model.step_literals(action, list(names))
            ended = {a for pos, a in eff if not pos}
            released = {x for pos, a in pre if pos and a in ended and a in self.model.visible for x in a[1:]}
        out = []
        for n in dict.fromkeys(names):
            if n not in self.model.problem0.objects or n in released or f" {_plain(n)} " in self.text \
                    or ("object", n) in self.warned:
                continue
            self.warned.add(("object", n))
            out.append(f"the plan never mentions {n}. If this only prepares a step of the plan, keep the call as it "
                       "is; if it replaces something the plan names, use what the plan names")
        return out

    def _hidden(self, step, hidden) -> list[str]:
        """Hidden effects of a call, only if its step in the plan in words has a HIDDEN line: anything else (often
        the step's own text) has nothing to test, and testing it costs LLM calls."""
        texts = _texts(hidden)
        if texts and not set(_numbers(step)) & self.hidden_numbers:
            self.dropped_hidden += texts
            return []
        return texts

    def _expect(self, expect) -> list:
        out = read_expect(self.model, expect)
        if isinstance(expect, dict) and len(out) < len(expect):
            kept = {P.atom_str(a) for a, _ in out}
            self.dropped += [str(k) for k in expect if " ".join(str(k).lower().split()) not in kept
                             and not str(k).lower().startswith("(not")]
        return out


def _plain(text: str) -> str:
    return " ".join(re.sub(r"[^a-z0-9]+", " ", (text or "").lower()).split())


def _args(call: dict) -> dict:
    a = call.get("args")
    return a if isinstance(a, dict) else {k: v for k, v in call.items() if k not in ("tool", "call", "args")}


def _int(v):
    try:
        return int(v)
    except (TypeError, ValueError):
        return None


def _numbers(v) -> list[int]:
    return [n for n in (_int(x) for x in (v if isinstance(v, list) else [v])) if n is not None]


def _texts(v) -> list[str]:
    return [str(x).strip() for x in (v if isinstance(v, list) else [v] if v else []) if str(x).strip()]
