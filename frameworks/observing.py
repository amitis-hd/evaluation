"""The observation framework: planning, monitoring and recovery with an LLM that only proposes (see observing/).

  python run.py --worlds worlds --framework frameworks/observing.py --framework frameworks/doremi.py \
                --framework frameworks/reflect.py

The LLM sees only the PDDL domain and problem. It describes what every object and location can be used for once; then it
plans in plain language, with what should be seen after each step, and answers with JSON calls that the framework runs
as its own functions to build the plan. The plan runs one step at a time and is compared with those expectations. On a
failure, recovery learns from it and the goal is planned again in words. There is no classical planner.

Config (run.py passes {"syntax": ...}; the rest are defaults in observing/session.py): llm_attempts, plan_attempts,
max_depth, goal_recoveries, continue_planning, look.
"""
from bench.protocol import FrameworkBase, GiveUp

from observing.session import Agent


class Framework(FrameworkBase):
    name = "observing"
    feedback_detail = "detailed"     # the architecture has its own checks, so it gets the known failure reasons

    def start(self, task):
        if self.llm is None:
            raise RuntimeError("observing needs an LLM (set --framework-model / OPENAI_API_KEY)")
        self.agent = Agent(self.llm, task, self.config)
        self.loop = self.agent.run()
        return next(self.loop)

    def on_feedback(self, fb):
        try:
            return self.loop.send(fb)
        except StopIteration:
            return GiveUp("the framework has nothing more to do")

    def stats(self):
        s = self.llm.stats() if self.llm else {}
        if hasattr(self, "agent"):
            s.update(self.agent.report_stats())
        return s
