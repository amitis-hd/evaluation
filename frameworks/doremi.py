"""DoReMi (Guo et al. 2023, arXiv 2307.00329) emulated in a PDDL world.

Paper -> here
  LLM picks the NEXT skill, then continues with "Constraint: ..."  -> LLM returns STEP + CONSTRAINTS
  VLM answers "Is the constraint c satisfied?" (Yes/No) for every     -> Observe(...) on every constraint atom;
    constraint, every dt = 0.2 s while the skill runs                    the harness answers from the true world
                                                                         (one check after each step, or every
                                                                          `check_every` steps)
  any "No" -> abort, add "[Detector feedback: ...]" to the prompt,    -> same, and the LLM is asked for the next step
    replan                                                               given the updated history
The prompt follows the paper's Appendix C example: a running list of
"(n) step, [Constraint: ...]" lines with detector feedback inserted where violations happened.
Config: check_every (default 1), max_history (default 40 lines).
"""
from bench.agent_utils import feedback_text, literal_atom, read_steps, split_literals, task_text
from bench import pddl as P
from bench.protocol import Done, FrameworkBase, GiveUp, Observe, Plan, Unsolvable

SYSTEM = """The robot performs tasks in a world described in PDDL. At the same time, the robot needs to
satisfy some constraints to ensure the successful execution of each task.
Just fill in the blank and directly output the next step, followed by its constraints: the facts
(PDDL literals over the objects in the problem) that must be true once the step has been executed
and should stay true while the task continues.

Answer in exactly this format: a line with STEP: and one step, then a line with CONSTRAINTS: and the
constraint facts, each a PDDL literal in parentheses, for example
STEP: (puton cup table)
CONSTRAINTS: (on cup table) (not (holding cup))

If the goal is already achieved, answer: DONE
If the goal cannot be achieved with these objects, answer: UNSOLVABLE: <reason>"""


class Framework(FrameworkBase):
    name = "doremi"

    def start(self, task):
        if self.llm is None:
            raise RuntimeError("doremi needs an LLM (set --framework-model / OPENAI_API_KEY)")
        self.task = task
        self.history: list[str] = []
        self.n = 0
        self.constraints: list[str] = []
        self.steps_since_check = 0
        self.detector_queries = 0
        self.violations = 0
        self.syntax_repairs = 0
        self.step_line = None
        self.state = task.problem_pddl
        return self._next_step()

    # ---------------------------------------------------------------- LLM
    def _next_step(self, extra: str = ""):
        hist = self.history[-self.config.get("max_history", 40):]
        user = (task_text(self.task) + "\n\nCURRENT STATE (facts not listed are unknown, not false):\n" + self.state
                + "\n\nLLM output step by step:\n" + ("\n".join(hist) if hist else "(no steps yet)")
                + (f"\n{extra}" if extra else "") + f"\n({self.n + 1})")
        out = self.llm.chat([{"role": "system", "content": SYSTEM}, {"role": "user", "content": user}])
        upper = out.strip().upper()
        if upper.startswith("DONE"):
            return Done()
        if upper.startswith("UNSOLVABLE"):
            return Unsolvable(out.split(":", 1)[-1].strip())
        syntax = self.config.get("syntax", "strict")
        step_text, cons = None, []
        for line in out.splitlines():
            if line.strip().upper().startswith("STEP"):
                step_text = line.split(":", 1)[-1].strip() if ":" in line else line.strip()[4:].strip()
            elif line.strip().upper().startswith("CONSTRAINT"):
                cons = split_literals(line)
        if syntax == "strict":
            # the reply must have "STEP: (action-name arg ...)"; whatever stands there instead goes to the
            # harness unchanged and is rejected as a syntax error (the error is fed back like any failure)
            step = step_text or next((l.strip() for l in out.splitlines() if l.strip()), "(empty reply)")
        else:
            step = None
            if step_text and P.STRICT_STEP.match(step_text):
                step = step_text
            else:                                        # repair, and count it
                found = read_steps(step_text or out, "lenient")
                if not found and step_text:              # "STEP: putOn pillow chair" without parentheses
                    words = step_text.replace("`", "").replace("*", "").split()
                    found = ["(" + " ".join(words).lower() + ")"] if words else []
                if found:
                    step = found[0]
                    self.syntax_repairs += 1
            if step is None:
                self.syntax_repairs += 1
                if self.syntax_repairs <= self.config.get("max_unreadable", 3):   # ask again, counted
                    return self._next_step(extra + "\n[Format feedback: answer with a line 'STEP: (action arg ...)' "
                                           "and a line 'CONSTRAINTS: (literal) ...']")
                return GiveUp(f"could not read a step from the LLM output: {out[:200]}")
        self.n += 1
        self.constraints = cons
        self.history.append(f"({self.n}) {step}, [Constraint: {' '.join(cons) or 'none'}]")
        self.step_line = len(self.history) - 1
        return Plan([step])

    # ---------------------------------------------------------------- loop
    def _constraint_atoms(self):
        atoms = []
        for lit in self.constraints:
            try:
                atoms.append(literal_atom(lit)[0])
            except Exception:
                pass
        return atoms

    def _detect(self):
        """The "VLM": ask whether each constraint of the current step holds."""
        self.steps_since_check = 0
        atoms = self._constraint_atoms()
        if not atoms:
            return None
        self.detector_queries += len(atoms)
        return Observe(atoms)

    def on_feedback(self, fb):
        self.state = fb.problem_pddl
        if fb.kind == "step_result":
            if not fb.success:
                # mark the step as failed in DoReMi's own step list, then let the detector look anyway:
                # the detector watches the constraints whatever the executor reports
                if self.step_line is not None:
                    self.history[self.step_line] += " -> execution failed"
                self.history.append(f"[Execution feedback: {fb.message}]")
                return self._detect() or self._next_step()
            self.steps_since_check += 1
            if self.constraints and self.steps_since_check >= self.config.get("check_every", 1):
                return self._detect() or self._next_step()
            return self._next_step()
        if fb.kind == "observation":
            truth = {o.query: o.value for o in fb.observations}
            violated = []
            for lit in self.constraints:
                try:
                    atom, positive = literal_atom(lit)
                except Exception:
                    continue
                if atom in truth and truth[atom] is not None and truth[atom] != positive:
                    violated.append(lit)
            if violated:
                self.violations += 1
                self.history.append(f"[Detector feedback: not satisfied: {' '.join(violated)}]")
            return self._next_step()
        # plan_empty / invalid_response
        self.history.append(f"[Feedback: {feedback_text(fb, include_state=False)}]")
        return self._next_step()

    def stats(self):
        s = self.llm.stats() if self.llm else {}
        return {**s, "detector_queries": self.detector_queries, "constraint_violations": self.violations,
                "syntax_repairs": self.syntax_repairs}
