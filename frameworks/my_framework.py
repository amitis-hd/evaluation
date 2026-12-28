"""Template: put your framework here (or copy this file) and pass it with --framework.

The harness creates a new Framework() for every problem and talks to it like this:

    resp = fw.start(task)                 # task.domain_pddl, task.problem_pddl
    loop:
        Plan([...])      -> harness replaces the pending plan, executes the first step
        Continue()       -> harness executes the next pending step
        Observe([...])   -> harness answers from the TRUE (oracle) world; no step runs
                              "(pred a b)"   is this fact true now?
                              "lemon"        all true facts about an object
                              "action:press" the true definition of an action
        Done() / Unsolvable(reason) / GiveUp(reason) -> episode ends
        resp = fw.on_feedback(fb)

    fb.kind          "step_result" | "observation" | "plan_empty" | "invalid_response"
    fb.problem_pddl  the current VISIBLE state, as a full PDDL problem file
    fb.step, fb.success, fb.message, fb.added, fb.deleted     (after a step)
    fb.observations  list of Observation(query, answer, value) (after Observe)
    fb.remaining_plan, fb.step_index, fb.calls_left, fb.steps_left

The episode ends as soon as the true goal is reached. Every call to on_feedback counts as a
framework call in the report; Observe queries are counted by type.

self.llm is a cached OpenAI client: self.llm.chat(messages) -> str. Report anything extra by
returning it from stats().
"""
from bench.agent_utils import feedback_text, parse_decision, task_text
from bench.protocol import Continue, Done, FrameworkBase, GiveUp, Observe, Plan, Unsolvable


class Framework(FrameworkBase):
    name = "my_framework"
    feedback_detail = "detailed"     # this architecture has its own checks, so it gets granular errors

    def start(self, task):
        self.task = task
        # TODO: your planning here. This placeholder asks the LLM once for a full plan.
        out = self.llm.chat([{"role": "user", "content": task_text(task) +
                              "\n\nWrite a plan, one step per line, or UNSOLVABLE: <reason>."}])
        kind, val = parse_decision(out, self.config.get("syntax", "strict"))
        if kind == "unsolvable":
            return Unsolvable(val)
        return Plan(val) if val else GiveUp("no plan")

    def on_feedback(self, fb):
        # TODO: your monitoring / replanning here.
        if fb.kind == "step_result" and fb.success:
            return Continue()
        return GiveUp(feedback_text(fb, include_state=False))
