"""Iterative step-wise reflection (Tian et al. 2023, MacGyver, arXiv 2311.09682, section 6.2).

The LLM writes a full plan, then is asked to check every step for physical feasibility and to
revise the plan until it makes no more changes (at most `max_reflections` rounds). The plan is
then executed. If a step fails, the LLM gets the failure and the current state, writes a new
plan from there, and reflects on it again.
Config: max_reflections (default 3).
"""
from bench.agent_utils import feedback_text, parse_decision, task_text
from bench.protocol import Continue, Done, FrameworkBase, GiveUp, Plan, Unsolvable

SYSTEM = """You solve practical problems in a world described in PDDL.
Write a plan as a list of steps, one per line and nothing else on the line, for example
(pickup cup)
(puton cup table)
Use only actions from the domain and objects from the problem.
If the goal cannot be achieved, answer: UNSOLVABLE: <reason>
If the goal is already achieved, answer: DONE"""

REFLECT = """Check your plan step by step. For each step, given the state before it: are all of its
preconditions true, is it physically feasible, and do the objects really afford it?
If any step is wrong, write the complete corrected plan (one action per line).
If every step is correct, answer exactly: NO CHANGES"""


class Framework(FrameworkBase):
    name = "reflect"

    def start(self, task):
        self.syntax_stats = {}
        if self.llm is None:
            raise RuntimeError("reflect needs an LLM (set --framework-model / OPENAI_API_KEY)")
        self.msgs = [{"role": "system", "content": SYSTEM},
                     {"role": "user", "content": task_text(task) + "\n\nWrite the plan."}]
        self.reflections = 0
        return self._plan_and_reflect()

    def _ask(self, content=None):
        if content:
            self.msgs.append({"role": "user", "content": content})
        out = self.llm.chat(self.msgs)
        self.msgs.append({"role": "assistant", "content": out})
        return out

    def _plan_and_reflect(self, content=None):
        kind, val = parse_decision(self._ask(content), self.config.get("syntax", "strict"), self.syntax_stats)
        if kind != "plan":
            return Unsolvable(val) if kind == "unsolvable" else Done()
        plan = val
        for _ in range(self.config.get("max_reflections", 3)):
            out = self._ask(REFLECT)
            self.reflections += 1
            if "NO CHANGES" in out.upper():
                break
            kind, val = parse_decision(out, self.config.get("syntax", "strict"), self.syntax_stats)
            if kind == "unsolvable":
                return Unsolvable(val)
            if kind == "plan" and val:
                plan = val
        return Plan(plan) if plan else GiveUp("the LLM produced no plan")

    def on_feedback(self, fb):
        if fb.kind == "step_result" and fb.success:
            return Continue()
        return self._plan_and_reflect(feedback_text(fb) + "\n\nWrite a new plan from the current state.")

    def stats(self):
        return {**(self.llm.stats() if self.llm else {}), "reflection_rounds": self.reflections,
                "syntax_repairs": self.syntax_stats.get("syntax_repairs", 0)}
