"""Checks of the framework that need no LLM: its pieces, and whole episodes in the real harness with a scripted LLM.
Run from the benchmark folder:  python -m observing.tests.test_observing"""
import itertools
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from bench import pddl as P                                                  # noqa: E402
from bench.agent_utils import task_text                                      # noqa: E402
from bench.harness import Episode                                            # noqa: E402
from bench.protocol import Task                                              # noqa: E402
from frameworks.observing import Framework                                   # noqa: E402
from observing import compact as C                                            # noqa: E402
from observing.llm_manager import PROMPTS, Function                          # noqa: E402
from observing.model import Model                                            # noqa: E402
from observing.plan_tools import CannotExpress, PlanTools, word_steps        # noqa: E402
from observing.steps import ContinuePlanning, LookStep              # noqa: E402
from observing.tests.fake_llm import MARKERS, FakeLLM                        # noqa: E402

GOAL = "(achieved rain-collected)"


def act(step, action, *objects, **expect):
    return {"tool": "act", "args": {"step": step, "action": action, "objects": list(objects), **expect}}


GARDEN = ("""IDEA: the kiddie-pool in the garden catches rain.
PLAN:
1. Pick up the kiddie-pool.
   EXPECT: the kiddie-pool is in hand.
2. Go to the garden with it.
   EXPECT: at the garden.
3. Set the kiddie-pool down.
   EXPECT: rain-collected.""", json.dumps([
    act(1, "pickup", "kiddie-pool", expect={"(holding kiddie-pool)": True}),
    act(2, "moveTo", "garden", expect={"(actor-at garden)": True}),
    act(3, "putdown", "kiddie-pool", expect={"(placed-at kiddie-pool garden)": True, GOAL: True}),
    {"tool": "submit_plan", "args": {}}]))
GRILL = ("""IDEA: put it on the grill.
PLAN:
1. Pick up the kiddie-pool.
2. Go to the grill.
3. Put the kiddie-pool on the grill.
   EXPECT: rain-collected.""", json.dumps([
    act(1, "pickup", "kiddie-pool", expect={"(holding kiddie-pool)": True}),
    act(2, "moveTo", "grill"), act(3, "putOn", "kiddie-pool", "grill", expect={GOAL: True})]))


def world(pid):
    d = ROOT / "worlds" / pid
    return {f.name: f.read_text() for f in d.glob("*.pddl")}, json.loads((d / "meta.json").read_text())


def agent_model(pid):
    t, _ = world(pid)
    return Model(t["agent_domain.pddl"], t["agent_problem.pddl"])


def episode(plans, pid="1010", **answers):
    llm = FakeLLM({"DRAFT_PLAN": [p[0] for p in plans], "MAKE_TOOL_CALLS": [p[1] for p in plans], **answers})
    texts, meta = world(pid)
    r = Episode(pid, texts, meta, Framework(llm, {})).run()
    assert r["error"] is None, r["error"]
    return r, llm


def kinds(llm):
    return [k for k, _ in llm.prompts]


def test_prompts_match_functions():
    assert {f.value for f in Function} == {p.name for p in PROMPTS.glob("*.txt")}
    assert set(MARKERS) == {f.name for f in Function}


def test_order_and_success():
    r, llm = episode([GARDEN])
    assert r["end_reason"] == "goal_reached" and r["steps_executed"] == 3, r
    assert kinds(llm) == ["DESCRIBE_OBJECTS", "DRAFT_PLAN", "MAKE_TOOL_CALLS"], kinds(llm)
    assert "AFFORDANCES-TEXT" in llm.prompts[1][1]
    assert not any("{" + slot + "}" in t for _, t in llm.prompts
                   for slot in ("goal", "domain", "problem", "functions", "affordances", "feedback", "tried"))


def test_recovers_and_affordances_once():
    r, llm = episode([GRILL, GARDEN])
    assert r["end_reason"] == "goal_reached", r["end_reason"]
    k = kinds(llm)
    assert k.count("DESCRIBE_OBJECTS") == 1 and k.count("DRAFT_PLAN") == 2, k
    second = [t for kind, t in llm.prompts if kind == "DRAFT_PLAN"][1]
    assert "(puton kiddie-pool grill)" in second and "AFFORDANCES-TEXT" in second


def test_same_plan_refused():
    r, llm = episode([GRILL])                       # the LLM never thinks of anything else
    assert not r["goal_reached"] and r["steps_executed"] < 30
    assert any("already tried from the same state" in t for k, t in llm.prompts if k == "DRAFT_PLAN")
    assert kinds(llm).count("DESCRIBE_OBJECTS") == 1


def test_no_natural_language():
    seen = []

    class Spy(FakeLLM):
        def chat(self, messages, json_mode=False):
            seen.extend(m["content"] for m in messages)
            return super().chat(messages, json_mode)
    texts, meta = world("1010")
    ep = Episode("1010", texts, meta, Framework(Spy({"DRAFT_PLAN": GRILL[0], "MAKE_TOOL_CALLS": GRILL[1]}), {}))
    ep.run()
    seen.append(task_text(Task("1010", *ep.agent_text)))      # what DoReMi and reflect are given
    assert not any("rainwater for your plants" in t or "@stated" in t for t in seen)
    assert "(:objects" in seen[-1] and "(:action" in seen[-1]


def test_calls_are_checked():
    t = PlanTools(agent_model("1010"), GARDEN[0], {GOAL})
    assert word_steps(GARDEN[0]) == [1, 2, 3]
    assert not t.receive([act(1, "pickup", "kiddie-pool"), act(2, "moveTo", "grill"), act(3, "putdown", "ghost"),
                          {"tool": "fly", "args": {}}])
    e = t.run()
    assert len(e) == 3 and "never mentions grill" in e[0] and "ghost" in e[1] and "fly" in e[2], e
    # only the wrong ones are sent again
    assert not t.receive([{"call": 2, **act(2, "moveTo", "garden")},
                          {"call": 3, **act(3, "putdown", "kiddie-pool")}, {"call": 4, "tool": "submit_plan"}])
    assert not t.run(), t.run()
    assert [s.text() for s in t.steps] == ["(pickup kiddie-pool)", "(moveto garden)", "(putdown kiddie-pool)"]


def test_missing_step_and_order():
    t = PlanTools(agent_model("1010"), GARDEN[0], {GOAL})
    t.receive([act(1, "pickup", "kiddie-pool"), act(3, "putdown", "kiddie-pool")])
    assert t.run() == ['step 2 of the plan has no call: add one with "step": 2']
    t.receive([act(2, "moveTo", "garden")])
    assert not t.run() and t.steps[1].call() == "(moveto garden)"
    whole = [act(1, "pickup", "kiddie-pool"), act(2, "moveTo", "garden"), act(3, "putdown", "kiddie-pool")]
    t.receive(whole)                                            # the whole plan again replaces it, no duplicates
    assert not t.run() and len(t.steps) == 3
    # an action that cannot run at its place is sent back until it is fixed or insisted on
    t = PlanTools(agent_model("1010"), "1. go to the garden\n2. pick up the kiddie-pool", {GOAL})
    t.receive([act(1, "moveTo", "garden"), act(2, "putOn", "kiddie-pool", "kiddie-pool")])
    assert "cannot run at that point" in t.run()[0] and "cannot run at that point" in t.run()[0]
    t.receive([{"call": 2, "keep": True, **act(2, "putOn", "kiddie-pool", "kiddie-pool")}])
    assert not t.run()


def held(pid, *atoms):
    m = agent_model(pid)
    m.visible = frozenset((m.visible | set(atoms)) - {("free", "left-hand"), ("free", "right-hand")})
    m.revealed |= {("free", "left-hand"), ("free", "right-hand")} | set(atoms)
    return m


def test_small_errors_keep_the_plan():
    # run 1011: hands full of hammer and hose, a new idea with the bucket that forgets to free a hand
    m = held("1011", ("holding", "hammer"), ("in-hand", "hammer", "right-hand"),
             ("holding", "hose"), ("in-hand", "hose", "left-hand"))
    t = PlanTools(m, "1. Pick up the bucket.\n2. Use the bucket.", {"(achieved flow-started)"})
    t.receive([act(1, "pickup", "bucket"), act(2, "useTool", "bucket")])
    e = t.run()
    assert len(e) == 1 and "(holding hammer)" not in e[0] and "(in-hand hammer right-hand)" in e[0], e
    t.receive([{"call": 1, **act(1, "putdown", "hammer")}, {"call": 1, **act(1, "pickup", "bucket")}])
    assert not t.run(), t.run()                                  # putting the hammer down is not questioned
    assert [s.call() for s in t.steps] == ["(putdown hammer)", "(pickup bucket)", "(usetool bucket)"]
    # another object is questioned once, then accepted; a call can be dropped
    t = PlanTools(agent_model("1010"), "1. Pick up the kiddie-pool.", {GOAL})
    t.receive([act(1, "moveTo", "grill"), act(1, "moveTo", "shed"), act(1, "pickup", "kiddie-pool")])
    assert len(t.run()) == 2
    t.receive([{"call": 1, "tool": "remove"}])
    assert not t.run() and [s.call() for s in t.steps] == ["(moveto shed)", "(pickup kiddie-pool)"]


def test_plan_goes_back_to_be_corrected():
    bad = json.dumps([act(1, "pickup", "kiddie-pool"), act(2, "moveTo", "gardn"), act(3, "putdown", "kiddie-pool")])
    r, llm = episode([GARDEN, GARDEN], MAKE_TOOL_CALLS=[bad] * 5 + [GARDEN[1]])
    assert r["end_reason"] == "goal_reached"
    k = kinds(llm)
    assert k.count("MAKE_TOOL_CALLS") == 6 and k.count("DRAFT_PLAN") == 2 and "CHOOSE_TOOLS" not in k, k
    again = [t for kind, t in llm.prompts if kind == "DRAFT_PLAN"][1]
    assert "Keep the idea" in again and "gardn" in again and "IDEA: the kiddie-pool in the garden" in again


def test_other_functions():
    m = agent_model("1010")
    t = PlanTools(m, "1. look at the mower-bag\n2. use it", {GOAL})
    t.receive([{"tool": "look", "args": {"step": 1, "object": "mower-bag", "question": "is it mesh?"}},
               act(2, "pickup", "mower-bag")])
    assert not t.run() and isinstance(t.steps[0], LookStep) and isinstance(t.steps[1], ContinuePlanning)
    t = PlanTools(m, "1. collect rain-collected", {GOAL})
    t.receive([{"tool": "reach_state", "args": {"step": 1, "state": GOAL}}])
    assert "the goal itself" in t.run()[0]
    t = PlanTools(m, "1. fly", {GOAL})
    t.receive([{"tool": "cannot_express", "args": {"step": 1, "why": "no wings"}}])
    try:
        t.run()
        raise AssertionError("cannot_express did not go back to planning")
    except CannotExpress:
        pass


def test_reach_state_and_hidden():
    calls = [{"tool": "reach_state", "args": {"step": 1, "state": "(holding kiddie-pool)"}},
             act(2, "moveTo", "garden", hidden=["the ground is firm"]), act(3, "putdown", "kiddie-pool")]
    child = ("1. Pick up the kiddie-pool.", json.dumps([act(1, "pickup", "kiddie-pool")]))
    words = GARDEN[0].replace("   EXPECT: at the garden.", "   EXPECT: at the garden.\n   HIDDEN: the ground is firm.")
    r, llm = episode([(words, json.dumps(calls)), child])
    assert r["end_reason"] == "goal_reached", r["end_reason"]
    assert kinds(llm).count("DESIGN_TEST") == 1 and kinds(llm).count("DESCRIBE_OBJECTS") == 1


def test_bad_answers_end_cleanly():
    for words, calls in (("", ""), ("no steps here", "[]"), (GARDEN[0], "not json"), (GARDEN[0], "[1, 2]"),
                         (GARDEN[0], '[{"tool": "act", "args": {"step": 1}}]')):
        r, _ = episode([(words, calls)])
        assert r["end_reason"] == "gave_up" and r["steps_executed"] == 0, r["end_reason"]


def test_expectations():
    r, llm = episode([("1. Pick up the kiddie-pool.\n2. Go to the garden.", json.dumps([
        act(1, "pickup", "kiddie-pool", expect={"(holding kiddie-pool)": False, "(free right-hand)": False}),
        act(2, "moveTo", "garden", expect={GOAL: True})]))])
    learn = [t for k, t in llm.prompts if k == "LEARN_FROM_MISMATCH"]
    assert learn and "rain-collected" in learn[0] and "(moveto garden)" in learn[0]    # step 1's slips are not failures


def test_prompt_files_used_and_filled():
    r, llm = episode([GRILL, GARDEN])
    st = r["framework_stats"]
    used = st["prompt_files"]
    for name in ("DESCRIBE_OBJECTS", "DRAFT_PLAN", "MAKE_TOOL_CALLS", "CHOOSE_TOOLS"):
        assert used[name]["file"] == "prompts/" + Function[name].value and used[name]["calls"] > 0, used
    assert st["prompt_unfilled_slots"] == {}, st["prompt_unfilled_slots"]
    assert not any(e.startswith("[PROMPT WARNING]") for e in st["events"])
    assert any(e.startswith("[LLM DRAFT_PLAN] (prompts/draft_plan.txt @") for e in st["events"])
    plan_prompt = [t for k, t in llm.prompts if k == "DRAFT_PLAN"][0]
    assert "RULES FOR THE PLAN" in plan_prompt and "CORE:" in plan_prompt
    assert "REPAIR" in [t for k, t in llm.prompts if k == "CHOOSE_TOOLS"][0]


def test_decision_marks_method_and_steers():
    grill = ("IDEA: put it on the grill.\nCORE: put the kiddie-pool on the grill.\n" + GRILL[0].split("\n", 1)[1],
             GRILL[1])
    keep = json.dumps({"decision": "REPAIR", "core": "put the kiddie-pool on the grill", "failed_step_role": "support",
                       "explanation": "the robot must be at the grill first", "tools": []})
    r, llm = episode([grill, GARDEN], CHOOSE_TOOLS=keep)
    assert r["end_reason"] == "goal_reached", r["end_reason"]
    second = [t for k, t in llm.prompts if k == "DRAFT_PLAN"][1]
    assert "[method: INTERRUPTED; failed step was support]" in second, second
    assert "core: put the kiddie-pool on the grill" in second
    assert "KEEP THE METHOD" in second
    assert r["framework_stats"]["decision_repair"] == 1


def test_bad_decision_is_asked_again():
    bad = json.dumps({"decision": "MAYBE", "explanation": "x", "tools": []})
    good = json.dumps({"decision": "RETHINK", "core": "c", "failed_step_role": "core", "explanation": "x", "tools": []})
    r, llm = episode([GRILL, GARDEN], CHOOSE_TOOLS=[bad, good])
    second = [t for k, t in llm.prompts if k == "CHOOSE_TOOLS"][1]
    assert '"decision" must be one of' in second
    assert r["framework_stats"]["decision_rethink"] == 1


def test_actor_at_refusal_names_the_move():
    m = agent_model("310")
    m.observed(("actor-at", "chair"), False)                    # as in the run: observed before the step
    words = "IDEA: books under the chair.\nPLAN:\n1. Pick up the books.\n2. Put the books under the chair."
    t = PlanTools(m, words, set())
    errs = t.receive([act(1, "pickup", "books"), act(2, "putUnder", "books", "chair"),
                      {"tool": "submit_plan", "args": {}}]) or t.run()
    assert any("(actor-at chair) is made true by (moveTo chair)" in e for e in errs), errs


def test_hidden_only_where_the_plan_says_hidden():
    words = ("IDEA: x\nPLAN:\n1. Pick up the kiddie-pool.\n   EXPECT: held.\n2. Go to the garden.\n"
             "   EXPECT: there.\n   HIDDEN: the pool is level.\n3. Set it down.\n   EXPECT: rain-collected.")
    t = PlanTools(agent_model("1010"), words, {GOAL})
    calls = [act(1, "pickup", "kiddie-pool", hidden=["Pick up the kiddie-pool."]),
             act(2, "moveTo", "garden", hidden=["the pool is level."]),
             act(3, "putdown", "kiddie-pool", expect={GOAL: True}, hidden=["Set it down."])]
    assert not t.receive(calls) and not t.run(), t.run()
    assert [s.hidden for s in t.steps] == [[], ["the pool is level."], []], [s.hidden for s in t.steps]
    assert t.dropped_hidden == ["Pick up the kiddie-pool.", "Set it down."]


def test_no_design_test_without_hidden_line():
    calls = json.loads(GARDEN[1])
    for c in calls:
        if c["tool"] == "act":
            c["args"]["hidden"] = ["restating the step"]
    r, llm = episode([(GARDEN[0], json.dumps(calls))])
    assert r["end_reason"] == "goal_reached"
    assert "DESIGN_TEST" not in kinds(llm), kinds(llm)
    assert r["framework_stats"]["hidden_dropped"] == 3


def test_empty_test_plan_is_not_asked_again():
    words = GARDEN[0].replace("   EXPECT: at the garden.", "   EXPECT: at the garden.\n   HIDDEN: the pool is level.")
    calls = json.loads(GARDEN[1])
    calls[1]["args"]["hidden"] = ["the pool is level."]
    r, llm = episode([(words, json.dumps(calls))], DESIGN_TEST="1. Intended outcome ...\n4. No test is possible.\n\nPLAN")
    assert r["end_reason"] == "goal_reached"
    assert kinds(llm).count("DESIGN_TEST") == 1, kinds(llm)


def test_impossible_subgoal_is_refused_and_recorded():
    m = agent_model("328")
    m.observed(("has-property", "shoebox", "supports-weight"), False)
    t = PlanTools(m, "1. Go to the shoebox.\n2. Stand on the shoebox.", {"(achieved web-removed)"})
    errs = t.receive([act(1, "moveTo", "shoebox"),
                      {"tool": "reach_state", "args": {"step": 2, "state": "(standing-on shoebox)"}}]) or t.run()
    assert errs and "can never be reached" in errs[0] and "supports-weight" in errs[0], errs
    assert not m.unreachable(("standing-on", "lathe")) and not m.unreachable(("achieved", "web-removed"))

    from types import SimpleNamespace
    from observing.session import Agent, Session
    texts, _ = world("328")
    agent = Agent(FakeLLM({}), SimpleNamespace(domain_pddl=texts["agent_domain.pddl"],
                                               problem_pddl=texts["agent_problem.pddl"]))
    agent.model.observed(("has-property", "shoebox", "supports-weight"), False)
    root = Session(agent, agent.model.goal)
    child = Session(agent, ["standing-on", "shoebox"], parent=root)
    child.tried.append("idea: climb the shoebox | steps: (climbonobject shoebox) -> refused")
    record = agent.record_subgoal_failure(root, child)
    assert "IMPOSSIBLE (shown" in record and "supports-weight" in record and "does not show" in record, record
    assert "(standing-on shoebox)" in agent.impossible
    assert any("IMPOSSIBLE" in x for x in agent.memory.relevant({"standing-on"}))
    t = PlanTools(agent.model, "1. Stand on the shoebox.", set(), impossible=agent.impossible)
    errs = t.receive([{"tool": "reach_state", "args": {"step": 1, "state": "(standing-on shoebox)"}}]) or t.run()
    assert errs and "already found impossible" in " ".join(errs), errs
    other = Session(agent, ["standing-on", "lathe"], parent=root)
    record = agent.record_subgoal_failure(root, other)
    assert record.startswith("subgoal (standing-on lathe): FAILED (not shown") and "(standing-on lathe)" not in agent.impossible


def _normal(e):
    """A formula with nothing that only depends on how it is written: nested and/or flat, parts in order."""
    if not isinstance(e, list) or not e:
        return e
    if e[0] in ("forall", "exists"):
        def put(x, names):
            return [put(y, names) for y in x] if isinstance(x, list) else names.get(x, x)
        forms = []                                       # whatever the variables are called and listed in what order
        for order in itertools.permutations(C._pairs(e[1])):
            names = {v: f"?{i}{t}" for i, (v, t) in enumerate(order)}
            forms.append([e[0], sorted(names.values()), _normal(put(e[2], names))])
        return min(forms, key=str)
    e = [_normal(x) for x in e]
    if e[0] in ("and", "or"):
        parts = []
        for x in e[1:]:
            parts += x[1:] if isinstance(x, list) and x and x[0] == e[0] else [x]
        return [e[0]] + sorted(parts, key=str) if len(parts) > 1 else parts[0]
    return e


def _written_out(e, preds, default):
    """Undoes the shorthand of compact.domain_text."""
    if not isinstance(e, list) or not e:
        return e
    if e[0] == "frees-hand":
        return C.FREED_ALL if e[1] == "*" else C._put(C.FREED, e[1])
    if e[0] == "and":
        parts = []
        for x in e[1:]:
            pair = next((p for p in C.PAIRS if isinstance(x, list) and x[0] == p[0]), None)
            parts += [C._put(pair[1], x[1]), C._put(pair[2], x[1])] if pair else [x]
        e = ["and"] + parts
    if e[0] == "not" and "*" in e[1]:
        atom, types, vs = list(e[1]), [t for _, t in preds[e[1][0]]], []
        for i, x in enumerate(atom[1:]):
            if x == "*":
                atom[i + 1] = f"?s{i}"
                vs += [f"?s{i}", "-", types[i]]
        return ["forall", vs, ["when", atom, ["not", atom]]]
    if e[0] in ("forall", "exists"):
        vs = [x for v, t in C._pairs(e[1]) for x in (v, "-", t or default)]
        return [e[0], vs, _written_out(e[2], preds, default)]
    return [_written_out(x, preds, default) for x in e]


def test_short_domain_says_the_same():
    m = agent_model("1010")
    text, d = m.domain_pddl(), m.domain()
    assert C.count(text) < 0.8 * C.count(m.domain_text0)
    assert "physobj" in text.split("How to read it: ")[1].split(".")[0]
    e = P.parse_sexpr("\n".join(ln.split(" ; ")[0] for ln in text.splitlines() if not ln.startswith(";")))
    acts = {x[1]: x for x in e if isinstance(x, list) and x[0] == ":action"}
    assert set(acts) == set(d.actions)
    for name, act in d.actions.items():
        part = dict(zip(acts[name][2::2], acts[name][3::2]))
        params = [(v, t or "physobj") for v, t in C._pairs(part[":parameters"])]
        assert params == [tuple(x) for x in act.params], name
        for key, was in ((":precondition", act.pre), (":effect", act.eff)):
            now = C.expand(_written_out(part[key], d.predicates, "physobj")) if key in part else None
            if key == ":precondition" and len(params) > 1:           # said once for all actions
                now = ["and", now] + [c for c in C._apart(act)]
            assert _normal(now) == _normal(was), f"{name} {key}\n{now}\n{was}"
    for p in d.predicates:
        assert f"({p}" in text, p
    for o in d.constants:
        assert o in text, o


def test_conditions_in_plain_words():
    long = ("(or (actor-at hose) (exists (?e - entity) (and (actor-at ?e) (placed-at hose ?e))) "
            "(exists (?b - physobj) (and (actor-at ?b) (on hose ?b))))")
    text = C.plain(f"not met: {long}. Next.")
    assert "the robot is at hose or at the place where hose lies" in text and text.endswith(". Next."), text
    assert "(on hose ?b)" in text and C.plain("no (holding cup)") == "no (holding cup)"


def test_entries_share_the_room():
    e = C.Entries(["short"] + ["- **thing%d**: " % i + "word " * 200 for i in range(8)], drop=False)
    cut = str(e.cut(300))
    assert C.count(cut) < 360 and all(f"thing{i}" in cut for i in range(8)) and "short" in cut
    old = str(C.Entries([f"attempt {i} " + "x y z " * 30 for i in range(30)]).cut(200))
    assert "older left out" in old and "attempt 29" in old and "attempt 0 " not in old and C.count(old) < 260


def test_prompts_fit_the_window():
    """Long answers and many failures: every prompt leaves room for the answer, and nothing essential is cut."""
    long = "It is a long description with many words that says little of use. " * 60
    things = [o for o, t in agent_model("1010").problem0.objects.items() if t != "goal"]
    r, llm = episode([GRILL], DESCRIBE_OBJECTS="\n".join(f"- **{o}**: {long}" for o in things),
                     VERIFY_GOAL=long, LEARN_FROM_MISMATCH=long, DIAGNOSE_FAILURE=long,
                     CHOOSE_TOOLS=json.dumps({"decision": "RETHINK", "core": long, "failed_step_role": "core",
                                              "explanation": long, "tools": ["lesson", "replan"]}),
                     TOOL_INPUT=json.dumps({"text": long, "guidance": long, "about": []}))
    assert r["error"] is None, r["error"]
    for kind, text in llm.prompts:
        assert C.count(text) <= 8192 - 2000, (kind, C.count(text))
        if kind == "DRAFT_PLAN":
            assert all(f"**{o}**" in text for o in things) and "(goal (achieved" in text.replace(":", "")
            assert text.count("(:action ") == len(agent_model("1010").domain().actions)


def test_too_long_for_the_model_is_asked_again_shorter():
    class Small(FakeLLM):
        refused = 0

        def chat(self, messages, json_mode=False):
            if sum(C.count(m["content"]) for m in messages) > 5400:
                self.refused += 1
                raise RuntimeError("This model's maximum context length is 8193 tokens. However, you requested 9000")
            return super().chat(messages)
    from observing.llm_manager import LLMManager
    llm = Small({"DRAFT_PLAN": "ok"})
    slots = {"domain": "d " * 3000, "affordances": C.Entries(["- **a**: " + "word " * 4000], drop=False)}
    text, _ = LLMManager(llm).call(Function.DRAFT_PLAN, slots)
    assert text == "ok" and llm.refused >= 1


def test_same_lesson_is_kept_once():
    from observing.memory import WorkingMemory
    mem = WorkingMemory(agent_model("1010"))
    for t in ("Using the grill is not sufficient to collect rain; some additional condition is missing.",
              "Using the grill is not sufficient to collect the rain, some other additional condition is needed.",
              "The kiddie-pool is not sufficient to collect rain; some additional condition is missing.",
              "(pickup grill) can never run: it is not graspable.", "(pickup shears) can never run: it is not graspable."):
        mem.lesson("g", "t", t, [])
    assert [x["times"] for x in mem.lessons] == [2, 1, 1, 1], mem.lessons



def test_shorter_domain_and_problem():
    m = agent_model("333")
    d = m.domain_pddl()
    for x in ("(takes-hand ?o)", "(actor-follows ?o)", "(frees-hand *)", "; go to a place or to an object"):
        assert x in d, x
    for x in ('"near ?o" means', "A tool assembly", "it can have others", "; moveTo: "):
        assert x not in d, x
    p = m.problem_pddl()
    assert p.startswith(C.GROUPED) and "(placed-at {bowl, cards," in p and "(placed-at bracket curtain-rod)" in p, p
    assert C.grouped_line([("free", "left-hand"), ("free", "right-hand")]) == "(free left-hand) (free right-hand)"


def test_lesson_cause_said_once():
    from observing.memory import WorkingMemory
    mem = WorkingMemory(agent_model("1010"))
    mem.lesson("(achieved g)", "(pickup cup) failed: too far", "cups must be near", [])
    assert "(because: (pickup cup) failed: too far)" in mem.relevant(set())[0]
    shown = ["- idea: x | steps: (pickup cup) -> (pickup cup) failed: too far  [method: INTERRUPTED]"]
    assert mem.relevant(set(), shown)[0] == "[lesson] cups must be near", mem.relevant(set(), shown)



def test_plan_part_leaves_reasoning_out():
    from observing.plan_tools import plan_part, word_steps
    rambling = "IDEA: Let's see.\nPlan:\n1. Pickup bracket.\n2. hook it. Wait, that fails"
    assert plan_part("IDEA: maybe the bracket. " + "Let's see. " * 200 + "\n1. Pickup bracket.\n2. Hook it.") is None
    assert plan_part("1. Pick up the cup.\n2. Go.") == "1. Pick up the cup.\n2. Go."     # short, no header: a plan
    words = ("IDEA: " + "think " * 400 + "\nCORE: wedge the cards\nPLAN:\n1. pickup cards\n   EXPECT: held\n"
             "   HIDDEN: none\n2. fold cards")
    part = plan_part(words)
    assert part.startswith("IDEA: think") and "CORE: wedge the cards" in part and "HIDDEN: none" in part
    assert C.count(part) < 200 and word_steps(part) == [1, 2]
    assert word_steps(plan_part("IDEA: x\n**PLAN:**\n1. a\n2. b")) == [1, 2]
    assert plan_part(rambling.replace("Let's see.", "Let's see. " * 200)) is None     # "Plan:" inside reasoning
    assert word_steps(plan_part("**CORE:** x\n1. a\n2. b")) == [1, 2]   # no PLAN: line, steps after CORE:


def test_json_objects_without_array():
    from observing.llm_manager import extract_json
    assert extract_json('{"a": 1}\n{"b": 2}') == [{"a": 1}, {"b": 2}]
    assert extract_json('{"a": 1},\n{"b": 2}') == [{"a": 1}, {"b": 2}]
    assert extract_json('[{"a": 1}, {"b": 2}, {"c":') == [{"a": 1}, {"b": 2}]
    assert extract_json('{"a": 1}\n{"b": 2') == {"a": 1}
    assert extract_json('[{"a": 1}]') == [{"a": 1}] and extract_json('{"a": {"b": 1}}') == {"a": {"b": 1}}


def test_no_call_without_room_for_the_answer():
    from observing.llm_manager import LLMManager, NoRoom

    class LLM:
        calls = 0

        def chat(self, messages):
            LLM.calls += 1
            return "[]"
    m = LLMManager(LLM(), context_tokens=8192, answer_tokens=2000)
    slots = {"goal": "g", "plan": "x " * 20000, "functions": "", "domain": "", "problem": "", "feedback": ""}
    try:
        m.call(Function.MAKE_TOOL_CALLS, slots, min_answer=600)
        assert False, "should not be asked"
    except NoRoom:
        assert LLM.calls == 0
    m.call(Function.MAKE_TOOL_CALLS, {**slots, "plan": "1. a"}, min_answer=600)
    assert LLM.calls == 1



def test_edit_cannot_change_what_was_observed():
    from observing.memory import check_edits
    m = agent_model("333")
    m.observed(("has-property", "bracket", "graspable"), False)
    errs = check_edits(m, [{"op": "addFact", "fact": "(has-property bracket graspable)"}])
    assert errs and "observed to be false" in errs[0], errs
    assert not check_edits(m, [{"op": "addFact", "fact": "(has-property cards graspable)"}])


def test_cheapest_way_to_settle_a_precondition():
    from observing.model import parse_formula
    m = agent_model("333")
    f = parse_formula("(or (actor-at corkscrew) (exists (?b - physobj) (and (actor-at ?b) (on corkscrew ?b))))")
    m._w3 = m.world()
    old = set()
    assert m.value3(f, {}, old) is None and len(old) > 20                   # every fact it depends on
    assert m.needed3(f) == (None, {("actor-at", "corkscrew")})               # the cheapest way only
    g = parse_formula("(and (actor-at bowl) (free left-hand) (not (free left-hand)))")
    assert m.needed3(g) == (False, set())                                    # settled: nothing to ask


def test_move_to_where_the_robot_is_is_skipped():
    words = GARDEN[0].replace("PLAN:\n", "PLAN:\n0. Go to the shed.\n").replace("0. Go", "1. Go") \
        .replace("\n1. Pick", "\n2. Pick").replace("\n2. Go to the garden", "\n3. Go to the garden") \
        .replace("\n3. Set", "\n4. Set")
    calls = [act(1, "moveTo", "shed")] + [dict(c, args={**c["args"], "step": c["args"]["step"] + 1})
                                          for c in json.loads(GARDEN[1]) if c["tool"] == "act"] \
        + [{"tool": "submit_plan", "args": {}}]
    r, _ = episode([(words, json.dumps(calls))])
    assert r["end_reason"] == "goal_reached" and "(moveto shed)" not in r["executed_plan"], r["executed_plan"]


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn()
            print("ok", name)
