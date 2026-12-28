"""Helpers for writing LLM-based frameworks: prompt text and response parsing."""
from __future__ import annotations

import re

from . import pddl as P
from .protocol import Feedback, Task


KNOWLEDGE_NOTE = """ABOUT THIS TASK: you are acting in the real, physical world. The PDDL below is not a complete
model of it: it is only the interface the robot uses to execute plans, a vocabulary of actions you can
command and facts you can observe.
- The problem file lists only what you have been told or have seen so far. A fact that is not listed is
  UNKNOWN, not false: it may well be true (for example, whether an object can be grasped, is soft,
  rigid, sticky...).
- The domain gives each action's usual preconditions and effects. In the real world an action can have
  other effects too, depending on the objects involved, and those are not written down. A goal fact may
  come about only through such effects.
Use common sense about the objects and what the actions would really do. Try the actions you think will
work; the result of each step tells you what actually happened."""


STEP_SYNTAX = """HOW TO WRITE A STEP: one ground action in parentheses: the name of an action from the DOMAIN,
then the names of the objects it acts on, from the PROBLEM, separated by spaces, in the order of the
action's :parameters. For example, if the domain had actions pickup (?o) and puton (?top ?bottom) and the
problem had objects cup and table, these would be steps:
(pickup cup)
(puton cup table)
Write only that: no word like "action" or "step" inside the parentheses, no commas, no numbering, no
quotes or backticks. Upper and lower case do not matter. A step written any other way is not executed."""


def task_text(task: Task) -> str:
    return (f"{KNOWLEDGE_NOTE}\n\n{STEP_SYNTAX}\n\n"
            f"DOMAIN (PDDL):\n{task.domain_pddl}\n\nPROBLEM (PDDL, initial state and goal):\n{task.problem_pddl}")


def feedback_text(fb: Feedback, include_state: bool = True) -> str:
    lines = []
    if fb.kind == "step_result":
        lines.append(f"Executed {fb.step}: {'SUCCESS' if fb.success else 'FAILED'}. {fb.message}")
        if fb.added:
            lines.append("Became true: " + " ".join(fb.added))
        if fb.deleted:
            lines.append("Became false: " + " ".join(fb.deleted))
    elif fb.kind == "observation":
        for o in fb.observations:
            lines.append(f"Observed {o.query}: {o.answer}")
    else:
        lines.append(fb.message)
    if include_state:
        lines.append(f"\nCURRENT STATE (PDDL problem file; facts not listed are unknown, not false):\n{fb.problem_pddl}")
    return "\n".join(lines)


_DECORATION = re.compile(r"^\s*(?:\d+\s*[:.)]|[-*]|step\s*\d*\s*:)?\s*`*\s*", re.I)


def read_steps(text: str, syntax: str = "strict", stats: dict | None = None) -> list[str]:
    """Steps in an LLM reply, one per line.
    strict : a line that is exactly '(action-name arg ...)' is a step. A line that tries to be a step
             but is not in that form ('1. (pickup x)', '`(pickup x)`', '(pick up x,)') is passed on
             unchanged, so the harness rejects it as a syntax error. Other lines (prose) are ignored.
    lenient: such lines are repaired (numbering, bullets, backticks stripped); every repair is counted
             in stats["syntax_repairs"]."""
    out = []
    for line in text.splitlines():
        raw = line.strip()
        if not raw:
            continue
        if P.STRICT_STEP.match(raw):
            out.append(" ".join(raw.split()))
            continue
        core = _DECORATION.sub("", raw).rstrip("`").strip()
        if not core.startswith("("):
            continue                                    # prose
        if syntax == "strict":
            out.append(raw)                             # attempted step, wrong form: let the harness reject it
            continue
        found = P.extract_plan(core)
        if found:
            out.append(found[0])
            if stats is not None:
                stats["syntax_repairs"] = stats.get("syntax_repairs", 0) + 1
    return out


def parse_decision(text: str, syntax: str = "strict", stats: dict | None = None):
    """Returns ("unsolvable", reason) | ("done", "") | ("plan", [steps])."""
    m = re.search(r"UNSOLVABLE\s*:?\s*(.*)", text, re.I)
    plan = read_steps(text, syntax, stats)
    if m and not plan:
        return "unsolvable", m.group(1).strip()
    if re.search(r"^\s*DONE\b", text, re.I | re.M) and not plan:
        return "done", ""
    return "plan", plan


def split_literals(text: str) -> list[str]:
    """'(a x) (not (b y))' -> ['(a x)', '(not (b y))'] (top-level parenthesised groups)."""
    out, depth, start = [], 0, None
    for i, ch in enumerate(text):
        if ch == "(":
            if depth == 0:
                start = i
            depth += 1
        elif ch == ")" and depth:
            depth -= 1
            if depth == 0:
                out.append(" ".join(text[start:i + 1].lower().split()))
    return out


def literal_atom(lit: str) -> tuple[str, bool]:
    """'(not (p a))' -> ('(p a)', False); '(p a)' -> ('(p a)', True)."""
    e = P.parse_sexpr(lit)
    if isinstance(e, list) and e and e[0] == "not" and len(e) == 2 and isinstance(e[1], list):
        return P.to_str(e[1]), False
    return P.to_str(e), True
