"""Plan steps, and reading actions and expected facts from the LLM's text.

  GoalStep          a state to reach; a child session plans it
  ActStep           one action of the domain
  LookStep          look at an object and ask a question about what is seen
  ContinuePlanning  the rest depends on what is not known yet: plan again from what is observed
expect holds the observations the plan expects after the step, as (atom, bool); hidden the effects it expects that
cannot be seen, in plain words (they are tested).
"""
from __future__ import annotations

import json
import re
from dataclasses import dataclass, field

from bench import pddl as P

from .model import Model, conjuncts, is_literal, literal_parts, to_pddl


@dataclass
class GoalStep:
    goal: list                      # s-expression
    expect: list = field(default_factory=list)
    hidden: list = field(default_factory=list)

    def expected(self) -> list:
        return [literal_parts(c) for c in conjuncts(self.goal) if is_literal(c)]

    def text(self) -> str:
        return "reach " + P.to_str(self.goal)


@dataclass
class ActStep:
    name: str
    args: list
    pre: list = field(default_factory=list)
    eff: list = field(default_factory=list)
    expect: list = field(default_factory=list)
    hidden: list = field(default_factory=list)

    def call(self) -> str:
        return P.step_str(self.name, self.args)

    def expected(self) -> list:
        return self.eff

    def text(self) -> str:
        return self.call()


@dataclass
class LookStep:
    obj: str
    question: str

    def expected(self) -> list:
        return []

    def text(self) -> str:
        return f'look at {self.obj}: "{self.question}"'


@dataclass
class ContinuePlanning:
    why: str = ""

    def expected(self) -> list:
        return []

    def text(self) -> str:
        return "continue planning"


def parse_action_lines(text: str) -> list | None:
    """Steps in the Effect Validation format: an action line "(name arg ...)", each followed by a line with the JSON of
    the facts expected after it (or FAILURE). Returns [{"act", "expect", "fail"}], or None if there are none."""
    if not text:
        return None
    out = []
    for raw in text.splitlines():
        line = raw.replace("`", "").strip().rstrip(",")
        if not line:
            continue
        if line.startswith("{"):
            if out and out[-1]["expect"] is None:
                try:
                    js = json.loads(line)
                    out[-1]["expect"] = js if isinstance(js, dict) else {}
                except json.JSONDecodeError:
                    out[-1]["expect"] = {}
            continue
        if line.upper().startswith("FAILURE"):
            if out:
                out[-1]["fail"] = True
            continue
        m = re.match(r"^(?:\d+\s*[.)]\s*)?(\([^()]*\))\s*$", line)
        if m:
            out.append({"act": m.group(1), "expect": None, "fail": False})
    return out or None


def read_expect(model: Model, expect) -> list:
    """The expected facts of a step that are facts of the domain, as (atom, value); others are left out."""
    out = []
    if not isinstance(expect, dict):
        return out
    for k, v in expect.items():
        if not isinstance(v, bool):
            continue
        try:
            pos, atom = literal_parts(str(k))
        except P.PDDLError:
            continue
        if not model.check_atom(atom):
            out.append((atom, v if pos else not v))
    return out


def read_call(text: str) -> tuple[str, list[str]]:
    """'(press bag)', 'press(bag)', 'press bag' -> ('press', ['bag'])."""
    e = P.parse_sexpr(to_pddl(text))
    if not isinstance(e, list) or not e or any(isinstance(x, list) for x in e):
        raise P.PDDLError(f"not an action call: {text}")
    return e[0], list(e[1:])
