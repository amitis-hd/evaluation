"""The contract between the harness and a framework.

A framework is a Python file that defines `class Framework(FrameworkBase)`.
The harness makes a fresh instance for every problem, calls `start(task)` once,
then calls `on_feedback(feedback)` after every executed step, every observation
and whenever the pending plan runs out. Each call must return one Response.

Responses
---------
Plan(steps)          replace the pending plan with these steps and execute the first one
Continue()           keep executing the pending plan
Observe(queries)     ask about the true world (answered from the ORACLE), no step is executed
                       "(pred a b)"    -> is this atom true right now?
                       "lemon"         -> every true fact about this object (oracle vocabulary)
                       "action:press"  -> the true definition of action `press`
Done()               the framework believes the goal is reached
Unsolvable(reason)   the framework claims the problem cannot be solved
GiveUp(reason)       stop without a claim

Steps are strings like "(press bag lemon bottle table)".
"""
from __future__ import annotations

from dataclasses import dataclass, field


# --------------------------------------------------------------------------- responses

@dataclass
class Plan:
    steps: list[str]
    note: str = ""


@dataclass
class Continue:
    note: str = ""


@dataclass
class Observe:
    queries: list[str]
    note: str = ""


@dataclass
class Done:
    note: str = ""


@dataclass
class Unsolvable:
    reason: str = ""


@dataclass
class GiveUp:
    reason: str = ""


Response = Plan | Continue | Observe | Done | Unsolvable | GiveUp


# --------------------------------------------------------------------------- inputs

@dataclass
class Task:
    """What a framework is told: the PDDL files only. The natural-language problem is never passed on."""
    problem_id: str
    domain_pddl: str            # the AGENT domain (only what the prompt reveals)
    problem_pddl: str           # the AGENT problem (initial visible state + goal)


@dataclass
class Observation:
    query: str
    answer: str                 # human-readable answer
    value: bool | None = None   # for atom queries: True / False; None otherwise


@dataclass
class Feedback:
    kind: str                   # "step_result" | "observation" | "plan_empty" | "invalid_response"
    problem_pddl: str           # CURRENT visible state as a full PDDL problem file
    step: str | None = None     # the step that was just executed (step_result)
    success: bool | None = None
    message: str = ""           # what happened, in words (hidden causes are masked)
    added: list[str] = field(default_factory=list)     # visible facts that became true
    deleted: list[str] = field(default_factory=list)   # visible facts that became false
    observations: list[Observation] = field(default_factory=list)
    remaining_plan: list[str] = field(default_factory=list)
    step_index: int = 0         # number of steps executed so far
    calls_left: int = 0
    steps_left: int = 0


# --------------------------------------------------------------------------- base class

class FrameworkBase:
    """Subclass this. `self.llm` is a bench.llm.LLM (or None if no model is configured)."""

    name = "framework"
    # How much the execution layer explains to this framework. This is part of the architecture:
    #   "generic"  - what you get by plugging the framework into an executor: "(step) failed", the new
    #                state, and "unknown" for questions that cannot be answered. No reasons.
    #   "detailed" - the framework has its own checks: syntax errors, unknown actions, bad arguments,
    #                which (known) preconditions were not met, why a question cannot be answered.
    feedback_detail = "generic"

    def __init__(self, llm=None, config: dict | None = None):
        self.llm = llm
        self.config = config or {}

    def start(self, task: Task) -> Response:
        raise NotImplementedError

    def on_feedback(self, fb: Feedback) -> Response:
        raise NotImplementedError

    def stats(self) -> dict:
        """Optional extra numbers for the report (e.g. LLM calls, tokens)."""
        return {}
