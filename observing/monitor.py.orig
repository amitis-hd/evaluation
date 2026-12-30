"""Effect Validation: a test for an effect the plan expects but no observation shows. The checks of what can be seen use
the expectations written with the plan and run in session.Agent.check.
"""
from __future__ import annotations

from dataclasses import dataclass, field

from bench import pddl as P

from .llm_manager import Function
from .steps import ActStep, parse_action_lines, read_call, read_expect


@dataclass
class TestPlan:
    """A test in the Effect Validation format: steps run in order, each expected to fail (FAILURE) or to leave the
    given facts. needed=False: the LLM answered SUCCESS (the effect is observable: nothing to test)."""
    effect: str
    steps: list = field(default_factory=list)      # (ActStep, expect_fail)
    needed: bool = True
    reasoning: str = ""


def design_test(agent, session, effect: str, after_step: str = "", mismatches: str = "") -> TestPlan | None:
    slots = {"line": after_step or "(no step yet)", "goal": P.to_str(session.goal),
             "mismatches": mismatches or f'none observed; the intended effect "{effect}" cannot be observed directly',
             "obs": agent.false_facts_text(session), "problem": agent.model.problem_pddl(session.goal),
             "domain": agent.model.domain_pddl()}
    feedback, thread = "", None
    for _ in range(agent.cfg["llm_attempts"]):
        slots["feedback"] = feedback
        text, thread = agent.llm.call(Function.DESIGN_TEST, slots, thread)
        errors = []
        plan = _read_test(agent, effect, text, errors)
        if plan is not None:
            return plan
        feedback = "Your test was rejected:\n- " + "\n- ".join(errors)
    return None


def _read_test(agent, effect, text, errors) -> TestPlan | None:
    t = (text or "").strip()
    if not t:
        errors.append("empty answer")
        return None
    head, sep, body = t.partition("\nPLAN")
    if not sep:
        if t.upper().startswith("PLAN"):
            head, body = "", t[4:]
        elif t.strip().strip("*").upper().startswith("SUCCESS"):
            return TestPlan(effect, needed=False, reasoning=t)
        else:
            errors.append('answer SUCCESS, or your reasoning, then a line PLAN, then the test steps')
            return None
    lines = parse_action_lines(body)
    if not lines:
        if body.strip().strip("*`").strip().upper() in ("", "NONE", "(NONE)", "N/A"):
            return TestPlan(effect, [], True, head.strip())     # no test can be made: untested, not asked again
        errors.append("no action lines after PLAN: write each action as (name arg ...) on its own line")
        return None
    steps = []
    for k, ln in enumerate(lines):
        try:
            name, args = read_call(ln["act"])
        except P.PDDLError:
            errors.append(f"step {k + 1}: cannot read {ln['act']}")
            continue
        errs = agent.model.check_step(name, args)
        if errs:
            errors += [f"step {k + 1}: " + e for e in errs]
            continue
        pre, eff = agent.model.step_literals(name, args)
        steps.append((ActStep(name, args, pre, eff, expect=read_expect(agent.model, ln["expect"])),
                      ln["fail"]))
    if errors:
        return None
    return TestPlan(effect, steps, True, head.strip())
