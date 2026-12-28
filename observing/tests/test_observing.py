"""Checks of the framework that need no LLM: its pieces, and whole episodes in the real harness with a scripted LLM.
Run from the benchmark folder:  python -m observing.tests.test_observing"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from bench.agent_utils import task_text                                      # noqa: E402
from bench.harness import Episode                                            # noqa: E402
from bench.protocol import Task                                              # noqa: E402
from frameworks.observing import Framework                                   # noqa: E402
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
    r, llm = episode([(GARDEN[0], json.dumps(calls)), child])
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


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn()
            print("ok", name)
