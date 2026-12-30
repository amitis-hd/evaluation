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
    assert "EVERY STEP MUST EARN ITS PLACE" in plan_prompt and "CORE:" in plan_prompt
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


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn()
            print("ok", name)
