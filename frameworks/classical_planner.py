"""Baseline with no LLM: a breadth-first planner over the AGENT domain.

It plans from the visible state, executes, and replans when a step fails or changes nothing
visible. It never retries a step in a state where it already failed or did nothing.
It shows how far perfect reasoning gets with only the revealed information, and it lets
you test the harness without an API key.
"""
from bench import pddl as P
from bench.protocol import Continue, FrameworkBase, Plan, Unsolvable


class Framework(FrameworkBase):
    name = "classical_planner"

    def start(self, task):
        self.domain = task.domain_pddl
        self.banned = set()
        self.plans = 0
        self.current = task.problem_pddl      # visible state before the next step
        return self._plan(task.problem_pddl)

    def _plan(self, problem_pddl):
        world = P.World.from_text(self.domain, problem_pddl)
        orig_apply = world.apply            # search never uses a step that has already failed

        def apply(state, name, args):
            if (state, P.step_str(name, args)) in self.banned:
                return P.StepResult(False, state, "banned")
            return orig_apply(state, name, args)

        world.apply = apply
        plan, status = world.bfs(max_nodes=self.config.get("max_nodes", 100_000))
        self.plans += 1
        if plan is None:
            return Unsolvable(f"no plan in the agent's model of the world ({status})")
        return Plan([P.step_str(n, a) for n, a in plan])

    def on_feedback(self, fb):
        before, self.current = self.current, fb.problem_pddl
        if fb.kind == "step_result":
            if fb.success and (fb.added or fb.deleted):
                return Continue()
            # failed, or succeeded with no visible effect: never try it in this state again
            try:
                state = P.World.from_text(self.domain, before).initial_state()
                self.banned.add((state, P.step_str(*P.parse_step(fb.step))))
            except P.PDDLError:
                pass
        return self._plan(fb.problem_pddl)

    def stats(self):
        return {"planner_calls": self.plans}
