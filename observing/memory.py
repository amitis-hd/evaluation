"""What the robot learns while it works (port of WorkingMemory): model edits as a tree of worlds, the recoveries it
tried, plain-language lessons, and observations.

Worlds: the root world is the model as it was given. An edit made by recovery is a child of the session's active
world ("given what we already changed, also change this"). Edits go into the model when they are made, so the retried
step or the next plan can use them; each world keeps its undo.
  APPLIED   in the model, waiting for a check to pass after it
  APPROVED  a check passed (or the goal succeeded) while it was applied
  REVERTED  undone; kept, with its evidence, so prompts can see what was tried
Each world has a probability: the LLM's likelihood moved by evidence (log-odds).
"""
from __future__ import annotations

import math
import re
from dataclasses import dataclass, field

from bench import pddl as P

from .compact import clip, one_line, plain
from .model import ActionEdit, Model, conjuncts, literal_parts, parse_formula, to_pddl

NAME = re.compile(r"[A-Za-z_][\w-]*")
NEGATIONS = {"not", "no", "never", "cannot", "without"}
LESSON_TOKENS, TRIGGER_TOKENS, OBSERVED_TOKENS = 130, 45, 70       # the most room one entry takes in a prompt


@dataclass
class Config:
    max_depth: int = 4
    evidence_weight: float = 0.7
    approve_weight: float = 1.0
    revert_weight: float = 1.0
    knowledge_limit: int = 15
    observations_in_prompts: int = 5


class World:
    def __init__(self, wid, parent, applied_by, explanation, trigger, prior, edits, undo, status):
        self.id, self.parent, self.applied_by = wid, parent, applied_by
        self.depth = 0 if parent is None else parent.depth + 1
        self.explanation, self.trigger = explanation, trigger
        self.prior = max(0.01, min(0.99, prior))
        self.edits = list(edits)
        self.undo = undo
        self.status = status
        self.children: list[World] = []
        self.evidence, self.positive, self.negative = 0.0, 0, 0
        self.outcome = ""
        names = set()
        for e in edits:
            names |= set(NAME.findall(describe_edit(e)))
        self.touches = names

    def live(self) -> bool:
        return self.status in ("ROOT", "APPLIED", "APPROVED")

    def probability(self) -> float:
        if self.parent is None:
            return 1.0
        return 1 / (1 + math.exp(-(math.log(self.prior / (1 - self.prior)) + self.evidence)))

    def live_ancestor(self) -> "World":
        w = self
        while not w.live():
            w = w.parent
        return w

    def render(self) -> str:
        if self.parent is None:
            return f"[W{self.id} original model]"
        return (f"[W{self.id} {self.status} p={self.probability():.2f} +{self.positive}/-{self.negative}] "
                f"{self.explanation} {[describe_edit(e) for e in self.edits]}"
                + (f" ({self.outcome})" if self.outcome else ""))


def describe_edit(e: dict) -> str:
    return e.get("op", "?") + "(" + ", ".join(str(v) for k, v in e.items() if k != "op") + ")"


# ============================================================================================= edits


EDIT_FORMAT = """{"likelihood": 0.7, "edits": [ ...operations... ]}
likelihood: how sure you are the model is wrong in this way (0..1).
One object per operation (PDDL literals; ?variables are the action's parameters):
  {"op":"addFact","fact":"(has-property cup sticky)"}
  {"op":"removeFact","fact":"(placed-at cup table)"}
  {"op":"addPrecondition","action":"dab","literal":"(has-property ?o sticky)"}
  {"op":"removePrecondition","action":"dab","literal":"(holding ?o)"}
  {"op":"addEffect","action":"dab","literal":"(when (has-property ?o sticky) (connected ?o ?s))"}
  {"op":"removeEffect","action":"dab","literal":"(dabbed ?o ?s)"}
All edits are checked together and applied together, or none is."""


def check_edits(model: Model, edits) -> list[str]:
    if not isinstance(edits, list) or not edits:
        return ['"edits" must be a non-empty list of operations']
    errs = []
    d = model.domain()
    for i, e in enumerate(edits):
        tag = f"edit {i + 1}: "
        if not isinstance(e, dict) or "op" not in e:
            errs.append(tag + 'each edit is an object with "op"')
            continue
        op = e["op"]
        try:
            if op in ("addFact", "removeFact"):
                pos, atom = literal_parts(str(e.get("fact", "")))
                if not pos:
                    errs.append(tag + "give the fact itself, not its negation")
                errs += [tag + x for x in model.check_atom(atom)]
                seen = model.known_value(atom) if model.is_known(atom) else None
                if pos and seen is (op == "removeFact"):
                    errs.append(tag + f"{P.atom_str(atom)} was observed to be {'true' if seen else 'false'}: an edit "
                                      "cannot change what was observed")
            elif op in ("addPrecondition", "removePrecondition", "addEffect", "removeEffect"):
                act = d.actions.get(str(e.get("action", "")).lower())
                if act is None:
                    errs.append(tag + f"unknown action {e.get('action')}")
                    continue
                params = {v: t for v, t in act.params}
                lit = parse_formula(str(e.get("literal", "")))
                if op.startswith("remove"):
                    part = act.pre if op == "removePrecondition" else act.eff
                    if P.to_str(lit) not in {P.to_str(c) for c in conjuncts(part)}:
                        errs.append(tag + f"{P.to_str(lit)} is not a top-level part of {act.name}'s "
                                          f"{'precondition' if op == 'removePrecondition' else 'effect'}")
                elif op == "addPrecondition":
                    errs += [tag + x for x in model.check_formula(lit, params)]
                else:
                    errs += [tag + x for x in _check_effect(model, lit, params)]
            else:
                errs.append(tag + f"unknown op {op}")
        except P.PDDLError as ex:
            errs.append(tag + f"could not read it: {ex}")
    return errs


def _check_effect(model: Model, e, params) -> list[str]:
    if isinstance(e, list) and e and e[0] == "when":
        if len(e) != 3:
            return ["when takes a condition and an effect"]
        return model.check_formula(e[1], params) + _check_effect(model, e[2], params)
    if isinstance(e, list) and e and e[0] == "and":
        return [x for part in e[1:] for x in _check_effect(model, part, params)]
    try:
        _, atom = literal_parts(e)
    except P.PDDLError as ex:
        return [str(ex)]
    return model.check_atom(atom, params)


def apply_edits(model: Model, edits) -> callable:
    """Applies checked edits; returns a function that undoes exactly them."""
    undo = []
    for e in edits:
        op = e["op"]
        if op in ("addFact", "removeFact"):
            atom = literal_parts(str(e["fact"]))[1]
            was = (atom in model.asserted, atom in model.removed)
            if op == "addFact":
                model.asserted.add(atom)
                model.removed.discard(atom)
            else:
                model.removed.add(atom)
                model.asserted.discard(atom)

            def u(atom=atom, was=was):
                (model.asserted.add if was[0] else model.asserted.discard)(atom)
                (model.removed.add if was[1] else model.removed.discard)(atom)
            undo.append(u)
        else:
            name = str(e["action"]).lower()
            ed = model.edits.setdefault(name, ActionEdit())
            lst = {"addPrecondition": ed.add_pre, "removePrecondition": ed.remove_pre,
                   "addEffect": ed.add_eff, "removeEffect": ed.remove_eff}[op]
            lit = to_pddl(str(e["literal"]))
            lst.append(lit)

            def u(lst=lst, lit=lit):
                if lit in lst:
                    lst.remove(lit)
            undo.append(u)
    model.changed()

    def undo_all():
        for f in reversed(undo):
            f()
        model.changed()
    return undo_all


# ============================================================================================= working memory


class WorkingMemory:
    def __init__(self, model: Model, config: Config | None = None):
        self.model = model
        self.config = config or Config()
        self._ids = 1
        self.root_world = World(self._next(), None, None, "original model", "", 1.0, [], None, "ROOT")
        self.worlds: list[World] = []
        self.lessons: list[dict] = []
        self.recoveries: list[str] = []
        self.observations: list[str] = []
        self.stats = {"worlds_applied": 0, "worlds_approved": 0, "worlds_reverted": 0, "lessons": 0}

    def _next(self):
        self._ids += 1
        return self._ids - 1

    # -------------------------------------------------------------------- worlds
    def apply(self, session, explanation: str, likelihood: float, edits, trigger: str):
        """Checks the edits against the model, applies them, and makes the new world the session's active world.
        Returns (world, errors)."""
        errs = check_edits(self.model, edits)
        if errs:
            return None, errs
        parent = (session.world or self.root_world).live_ancestor()
        if parent.depth + 1 > self.config.max_depth:
            return None, [f"too many nested edits (limit {self.config.max_depth}); revert some first"]
        undo = apply_edits(self.model, edits)
        w = World(self._next(), parent, session.gid, explanation, trigger, likelihood, edits, undo, "APPLIED")
        parent.children.append(w)
        self.worlds.append(w)
        session.world = w
        self.stats["worlds_applied"] += 1
        session.log("applied " + w.render())
        return w, []

    def approve_pending(self, applied_by=None, why="") -> list[World]:
        out = []
        for w in self.worlds:
            if w.status != "APPLIED" or (applied_by is not None and w.applied_by != applied_by):
                continue
            w.status, w.outcome = "APPROVED", why
            w.evidence += self.config.approve_weight
            w.positive += 1
            self.stats["worlds_approved"] += 1
            out.append(w)
        return out

    def revert_pending(self, applied_by=None, why="") -> list[World]:
        pending = sorted((w for w in self.worlds if w.status == "APPLIED"
                          and (applied_by is None or w.applied_by == applied_by)), key=lambda w: -w.depth)
        out = []
        for w in pending:
            if w.status == "APPLIED":
                out += self.revert(w, why)
        return out

    def revert(self, w: World, why: str) -> list[World]:
        out = []
        if not w.live() or w.parent is None:
            return out
        for c in w.children:
            out += self.revert(c, f"built on reverted W{w.id}")
        w.undo()
        w.status, w.outcome = "REVERTED", why
        w.evidence -= self.config.revert_weight
        w.negative += 1
        self.stats["worlds_reverted"] += 1
        out.append(w)
        return out

    def find(self, wid: int):
        return next((w for w in self.worlds if w.id == wid), None)

    # -------------------------------------------------------------------- evidence
    def record_evidence(self, name: str, confirmed: bool):
        for w in self.worlds:
            if name in w.touches and w.status in ("APPLIED", "APPROVED"):
                if confirmed:
                    w.evidence += self.config.evidence_weight
                    w.positive += 1
                else:
                    w.evidence -= self.config.evidence_weight
                    w.negative += 1

    def mark_exercised(self, names):
        for w in self.worlds:
            if w.status in ("APPLIED", "APPROVED") and set(names) & w.touches:
                w.positive += 1

    def on_goal_finished(self, succeeded: bool):
        if succeeded:
            self.approve_pending(None, "the goal succeeded")
        else:
            self.revert_pending(None, "the goal ended without success")

    # -------------------------------------------------------------------- recoveries, lessons, observations
    def add_recovery(self, mode, failure, explanation, tools, outcome):
        self.recoveries.append(f"[{mode}] {clip(one_line(failure), 50)} -> {clip(one_line(explanation), 80)}"
                               + (f" | tools: {', '.join(str(t).split(':')[0] for t in tools)}" if tools else "")
                               + f" | {outcome}")

    def lesson(self, goal_text: str, trigger: str, text: str, about):
        """Saves a lesson. If it says the same as an earlier one, it takes its place and counts how often it was seen."""
        text, times = one_line(plain(text)), 1
        for old in self.lessons:
            if old["goal"] == goal_text and self._same(old["text"], text):
                times = old["times"] + 1
                self.lessons.remove(old)
                break
        self.lessons.append({"goal": goal_text, "trigger": one_line(plain(trigger)), "text": text,
                             "about": set(about), "times": times})
        self.stats["lessons"] += 1

    def _same(self, a: str, b: str) -> bool:
        """Whether two lessons say the same: about the same things and steps, both or neither negated, and most words
        of the shorter one in the other."""
        def parts(t):
            words = set(NAME.findall(t.lower()))
            steps = {" ".join(m.split()) for m in re.findall(r"\([^()]*\)", t.lower())
                     if m.strip("()").split()[:1] and m.strip("()").split()[0] in self.model.base.actions}
            return words & set(self.model.objects), steps, bool(words & NEGATIONS), {w for w in words if len(w) > 3}
        (oa, sa, na, wa), (ob, sb, nb, wb) = parts(a), parts(b)
        return (oa, sa, na) == (ob, sb, nb) and len(wa & wb) >= 0.7 * max(1, min(len(wa), len(wb)))

    def observe(self, text: str):
        if text and text.strip():
            self.observations.append(one_line(text))

    def relevant(self, names, shown=()) -> list[str]:
        """Lines for prompts: every lesson, the newest observations, then edits (approved first, then applied, then
        reverted) that touch these names. shown: texts the same prompt has already (ALREADY TRIED): a lesson's cause
        that is in one of them is not said again."""
        out = [f"[lesson] {clip(l['text'], LESSON_TOKENS)}" + (f" (seen {l['times']} times)" if l["times"] > 1 else "")
               + ("" if l["trigger"] and any(one_line(l["trigger"]) in t for t in shown) else
                  f" (because: {clip(l['trigger'], TRIGGER_TOKENS)})") for l in self.lessons]
        out += ["[observed] " + clip(o, OBSERVED_TOKENS)
                for o in self.observations[-self.config.observations_in_prompts:]]
        wanted = set(names)
        order = {"APPROVED": 0, "APPLIED": 1, "REVERTED": 2}
        room = max(0, self.config.knowledge_limit - len(out))
        rel = sorted((w for w in self.worlds if w.touches & wanted or not wanted), key=lambda w: order[w.status])
        out += [w.render() for w in rel[:room]]
        return out
