"""The robot's model of the world: its PDDL domain (with edits), its belief, and vocabulary checks.

Ports the parts of DIARC the framework relies on: the action database and belief (as one PDDL domain and a set of
believed atoms), the PDDL generator (domain and problem text for prompts) and the PddlEditor (checked,
undoable model edits).

Literals are PDDL s-expression strings: "(holding fork)", "(not (holding fork))", "(and (a x) (b y))". Atoms are
tuples, as in bench.pddl: ("holding", "fork").
"""
from __future__ import annotations

import copy
import re
from dataclasses import dataclass, field

from bench import pddl as P

from . import compact

# --------------------------------------------------------------------------------------------- literals


def parse_formula(text: str):
    """A state or literal in PDDL or functional form, as an s-expression (nested lists)."""
    t = to_pddl(text)
    return P.parse_sexpr(t)


def to_pddl(text: str) -> str:
    """Accepts '(p a b)', 'p(a,b)', 'not(p(a))', 'and(p(a),q(b))', 'p a b'; returns PDDL s-expression text."""
    t = (text or "").strip().rstrip(".;,").strip()
    if not t:
        raise P.PDDLError("empty literal")
    if t.startswith("("):
        return " ".join(t.split()).lower()
    return _functional(t).lower()


def _functional(t: str) -> str:
    t = t.strip()
    open_ = t.find("(")
    if open_ < 0:
        parts = t.split()
        return "(" + " ".join(parts) + ")"
    name = t[:open_].strip()
    if not t.endswith(")"):
        raise P.PDDLError(f"cannot read {t!r}")
    inner = t[open_ + 1:-1]
    args, depth, start = [], 0, 0
    for i, ch in enumerate(inner):
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
        elif ch == "," and depth == 0:
            args.append(inner[start:i])
            start = i + 1
    args.append(inner[start:])
    out = []
    for a in args:
        a = a.strip()
        if not a:
            continue
        out.append(_functional(a) if "(" in a else a)
    return "(" + " ".join([name] + out) + ")"


def literal_parts(lit) -> tuple[bool, tuple]:
    """'(not (p a))' -> (False, ('p','a')); '(p a)' -> (True, ('p','a')). Raises for anything else."""
    e = parse_formula(lit) if isinstance(lit, str) else lit
    if isinstance(e, list) and len(e) == 2 and e[0] == "not" and isinstance(e[1], list):
        return False, _atom(e[1])
    return True, _atom(e)


def _atom(e) -> tuple:
    if not isinstance(e, list) or not e or any(isinstance(x, list) for x in e) or e[0] in ("and", "or", "not"):
        raise P.PDDLError(f"not a literal: {P.to_str(e) if isinstance(e, list) else e}")
    return tuple(e)


def lit_str(positive: bool, atom: tuple) -> str:
    return P.atom_str(atom) if positive else f"(not {P.atom_str(atom)})"


def conjuncts(e) -> list:
    """Top-level parts of an (and ...) formula; a literal is its own single part."""
    if e is None or e == []:
        return []
    if isinstance(e, list) and e and e[0] == "and":
        out = []
        for x in e[1:]:
            out += conjuncts(x)
        return out
    return [e]


def is_literal(e) -> bool:
    try:
        literal_parts(e)
        return True
    except P.PDDLError:
        return False


# --------------------------------------------------------------------------------------------- the model


@dataclass
class ActionEdit:
    """Edits to one action: literals added to or removed from its precondition and effect (top level)."""
    add_pre: list = field(default_factory=list)
    remove_pre: list = field(default_factory=list)
    add_eff: list = field(default_factory=list)
    remove_eff: list = field(default_factory=list)


class Model:
    """The agent's domain (as given, plus edits) and its belief about the current state.

    Belief = what is visible in the latest state file
             + facts asserted by recovery or by model edits (addFact), unless observed false
             - facts removed by model edits (removeFact) that are not visible
    Observed atoms: true ones show up in the visible state file (the harness reveals them); false ones are kept here.
    """

    def __init__(self, domain_text: str, problem_text: str):
        self.domain_text0 = domain_text
        self.base = P.parse_domain(domain_text)
        self.problem0 = P.parse_problem(problem_text)
        self.goal = self.problem0.goal
        self.objects = dict(self.base.constants)
        self.objects.update(self.problem0.objects)
        self.descriptions = _descriptions(domain_text)
        self.header = _header(domain_text)
        self.names = {n.lower(): n for n in re.findall(r"\(:action\s+([^\s)]+)", domain_text, re.I)}
        self.edits: dict[str, ActionEdit] = {}
        self.visible: frozenset = frozenset(self.problem0.init)
        self.asserted: set = set()
        self.removed: set = set()
        self.observed_false: set = set()
        self.revealed: set = set()
        self.revealed_objects: set = set()
        self._domain = None
        self._domain_text = None             # (domain, its text for prompts)

    # -------------------------------------------------------------------- state
    def update_visible(self, problem_text: str):
        try:
            p = P.parse_problem(problem_text)
        except P.PDDLError:
            return
        self.visible = frozenset(p.init)
        self.observed_false -= set(self.visible)
        self.revealed |= self.visible        # a fact once seen is never hidden again: its value is the visible state

    def observed(self, atom: tuple, value: bool):
        self.revealed.add(atom)
        if value:
            self.observed_false.discard(atom)
            self.removed.discard(atom)
        else:
            self.observed_false.add(atom)
            self.asserted.discard(atom)

    def observed_object(self, obj: str):
        """Looking at an object shows every true fact about it: from then on, every fact about it is known."""
        self.revealed_objects.add(obj)

    def is_known(self, atom: tuple) -> bool:
        """Whether the robot knows the atom's value. The benchmark shows every fact of the robot's vocabulary except
        the hidden ones; a fact stops being hidden once it is observed (or its object is looked at), so from then on
        the visible state is its value. A fact never observed and not visible may be hidden and true."""
        return (atom in self.visible or atom in self.revealed or atom in self.observed_false
                or any(x in self.revealed_objects for x in atom[1:]))

    def belief(self) -> frozenset:
        b = set(self.visible) | {a for a in self.asserted if not self.is_known(a)}
        b -= (self.removed - set(self.visible))
        return frozenset(b)

    def holds(self, formula, state=None) -> bool:
        w = self.world()
        return w.holds(formula, self.belief() if state is None else state)

    def known_value(self, atom: tuple):
        """True / False if the robot knows the atom's value (seen, observed, or asserted by recovery), None if not."""
        if self.is_known(atom):
            return atom in self.visible
        if atom in self.asserted:
            return True
        return None

    def value3(self, f, b=None, unknown: set | None = None):
        """A formula's value from what is known: True, False, or None when it depends on facts not known (collected
        in unknown)."""
        b = b or {}
        if not isinstance(f, list) or not f:
            return True
        op = f[0]
        if op == "and":
            vals = [self.value3(x, b, unknown) for x in f[1:]]
            return False if False in vals else (None if None in vals else True)
        if op == "or":
            vals = [self.value3(x, b, unknown) for x in f[1:]]
            return True if True in vals else (None if None in vals else False)
        if op == "not":
            v = self.value3(f[1], b, unknown)
            return None if v is None else not v
        if op == "imply":
            return self.value3(["or", ["not", f[1]], f[2]], b, unknown)
        if op in ("exists", "forall"):
            vals = [self.value3(f[2], c, unknown) for c in self._bindings(f, b)]
            if op == "exists":
                return True if True in vals else (None if None in vals else False)
            return False if False in vals else (None if None in vals else True)
        if op == "=":
            return b.get(f[1], f[1]) == b.get(f[2], f[2])
        atom = tuple(b.get(x, x) for x in f)
        v = self.known_value(atom)
        if v is None and unknown is not None:
            unknown.add(atom)
        return v

    def _bindings(self, f, b) -> list[dict]:
        """The bindings an (exists/forall (vars) body) ranges over, each extending b."""
        w = getattr(self, "_w3", None) or self.world()
        params, pending, vs, i = [], [], f[1], 0
        while i < len(vs):
            if vs[i] == "-" and i + 1 < len(vs):
                params += [(v, vs[i + 1]) for v in pending]
                pending, i = [], i + 2
            else:
                pending.append(vs[i])
                i += 1
        params += [(v, "object") for v in pending]
        combos = [dict(b)]
        for v, t in params:
            combos = [{**c, v: o} for c in combos for o in w.objects_of(t)]
        return combos

    def needed3(self, f, b=None) -> tuple:
        """(value3 of f, the unknown facts worth observing to settle it). Facts that cannot change the value are left
        out (a part of an and that is already false makes the others moot); of the ways an or / exists could still be
        true, only the one that needs the fewest facts observed is taken."""
        b = b or {}
        if not isinstance(f, list) or not f:
            return True, set()
        op = f[0]
        if op == "imply":
            return self.needed3(["or", ["not", f[1]], f[2]], b)
        if op == "not":
            v, s = self.needed3(f[1], b)
            return (None if v is None else not v), s
        if op in ("and", "or", "exists", "forall"):
            parts = [self.needed3(x, b) for x in f[1:]] if op in ("and", "or") else \
                [self.needed3(f[2], c) for c in self._bindings(f, b)]
            settles = False if op in ("and", "forall") else True        # one part with this value settles it
            if any(v is settles for v, _ in parts):
                return settles, set()
            open_ = [s for v, s in parts if v is None]
            if not open_:
                return not settles, set()
            return None, (set().union(*open_) if settles is False else min(open_, key=len))
        if op == "=":
            return b.get(f[1], f[1]) == b.get(f[2], f[2]), set()
        atom = tuple(b.get(x, x) for x in f)
        v = self.known_value(atom)
        return v, ({atom} if v is None else set())

    def blocked_by(self, name: str, args: list[str]) -> list[str]:
        """The preconditions of a step the robot knows to be false ([] if it may run: they hold, or depend on what
        is not known, which only trying the step can show)."""
        act = self.domain().actions.get(name)
        if act is None:
            return [f"unknown action {name}"]
        b = {v: a for (v, _), a in zip(act.params, args)}
        self._w3 = self.world()
        return [P.to_str(c, b) for c in conjuncts(act.pre) if self.value3(c, b) is False]

    def impossible(self, name: str, args: list[str]) -> list[str]:
        """The facts a step needs that are known to be false and that no action can make true (the step can
        never run)."""
        act = self.domain().actions.get(name)
        if act is None:
            return []
        b = {v: a for (v, _), a in zip(act.params, args)}
        self._w3 = self.world()
        added = self.added_predicates()
        out = []
        for c in conjuncts(act.pre):
            if is_literal(c) and self.value3(c, b) is False:
                pos, atom = literal_parts(_substitute(c, b))
                if pos and atom[0] not in added:
                    out.append(P.atom_str(atom))
        return out

    def unreachable(self, atom: tuple) -> list[str]:
        """Why a fact can never become true, from what the robot knows: it does not hold (known false, or not known
        to be true), and every action of the domain that can make it true can never run. [] if that is not shown."""
        atom = tuple(atom)
        now = self.known_value(atom)
        if now is True or (now is None and atom in self.belief()):
            return []
        reasons = [] if now is False else [f"{P.atom_str(atom)} is not known to be true now, and"]
        for act in self.domain().actions.values():
            for binding in _adders(act, atom):
                if binding is None:                      # it adds the fact in a way that cannot be checked here
                    return []
                args = [binding[v] for v, _ in act.params]
                why = self.impossible(act.name, args)
                if not why:
                    return []
                reasons.append(f"({act.name} {' '.join(args)}) needs {', '.join(why)}, known to be false, "
                               "and no action makes that true")
        if len(reasons) == (0 if now is False else 1):
            return []          # no action of the domain makes it: the domain does not say how it comes about
        return reasons

    def added_predicates(self) -> set:
        """The predicates some action's effect can make true."""
        out = set()

        def walk(e):
            if not isinstance(e, list) or not e:
                return
            if e[0] == "and":
                for x in e[1:]:
                    walk(x)
            elif e[0] in ("when", "forall"):
                walk(e[2])
            elif e[0] != "not":
                out.add(e[0])
        for act in self.domain().actions.values():
            walk(act.eff)
        return out

    def unknown_in_precondition(self, name: str, args: list[str]) -> set:
        """The facts not known that the step's unmet preconditions (by closed-world belief) depend on: for each, those
        of the way it could hold that needs the fewest observed (needed3)."""
        act = self.domain().actions.get(name)
        if act is None:
            return set()
        b = {v: a for (v, _), a in zip(act.params, args)}
        self._w3 = self.world()
        out = set()
        for c in conjuncts(act.pre):
            if not self._w3.holds(c, self.belief(), b):
                out |= self.needed3(c, b)[1]
        return out

    def ground_precondition(self, name: str, args: list[str]):
        act = self.domain().actions.get(name)
        b = {v: a for (v, _), a in zip(act.params, args)}
        return _substitute(act.pre, b)

    def predicted(self, name: str, args: list[str]):
        """The model's prediction of a step from belief: (added, deleted), or None if the model says it fails."""
        r = self.world().apply(self.belief(), name, args)
        if not r.ok and r.error_kind == "precondition" and not self.blocked_by(name, args):
            # the preconditions depend on facts not known: predict what the step does if it runs
            d = copy.deepcopy(self.domain())
            d.actions[name].pre = None
            w = P.World(d, self.world().problem)
            r = w.apply(self.belief(), name, args)
        return (set(r.added), set(r.deleted)) if r.ok else None

    # -------------------------------------------------------------------- domain
    def domain(self) -> P.Domain:
        if self._domain is None:
            d = copy.deepcopy(self.base)
            for name, ed in self.edits.items():
                act = d.actions[name]
                pre = [c for c in conjuncts(act.pre) if P.to_str(c) not in {to_pddl(x) for x in ed.remove_pre}]
                pre += [parse_formula(x) for x in ed.add_pre]
                act.pre = ["and"] + pre if pre else None
                eff = [c for c in conjuncts(act.eff) if P.to_str(c) not in {to_pddl(x) for x in ed.remove_eff}]
                eff += [parse_formula(x) for x in ed.add_eff]
                act.eff = ["and"] + eff if eff else None
            self._domain = d
        return self._domain

    def world(self, goal=None, state=None) -> P.World:
        prob = P.Problem(self.problem0.name, self.problem0.domain_name, dict(self.problem0.objects),
                         set(self.belief() if state is None else state), self.goal if goal is None else goal)
        return P.World(self.domain(), prob)

    def domain_pddl(self) -> str:
        """The whole domain as the robot models it now, in few tokens (for prompts)."""
        d = self.domain()
        if self._domain_text is None or self._domain_text[0] is not d:
            self._domain_text = (d, compact.domain_text(d, self.header, self.names, self.descriptions))
        return self._domain_text[1]

    def problem_pddl(self, goal=None) -> str:
        """The problem as the robot believes it now (for prompts)."""
        return compact.problem_text(self.problem0.name, self.problem0.domain_name, self.problem0.objects,
                                    self.belief(), self.goal if goal is None else goal)

    # -------------------------------------------------------------------- vocabulary checks
    def check_atom(self, atom: tuple, variables: dict | None = None) -> list[str]:
        """Errors for an atom: known predicate, right number of arguments, known objects (or the given variables),
        argument types."""
        d = self.domain()
        name = atom[0]
        if name == "=":
            return []
        if name not in d.predicates:
            return [f"unknown predicate {name} (use names exactly as in the domain)"]
        params = d.predicates[name]
        args = list(atom[1:])
        if len(args) != len(params):
            return [f"{name} takes {len(params)} argument(s), not {len(args)}"]
        errs = []
        for a, (_, t) in zip(args, params):
            if a.startswith("?"):
                if variables is None or a not in variables:
                    errs.append(f"{P.atom_str(atom)}: {a} is not a parameter here")
                elif not (d.is_subtype(variables[a], t) or d.is_subtype(t, variables[a])):
                    errs.append(f"{P.atom_str(atom)}: {a} is a {variables[a]}, {name} needs a {t} there")
            elif a not in self.objects:
                errs.append(f"{a} in {P.atom_str(atom)} is not a known object")
            elif not d.is_subtype(self.objects[a], t):
                errs.append(f"{P.atom_str(atom)}: {a} is a {self.objects[a]}, {name} needs a {t} there")
        return errs

    def check_formula(self, e, variables: dict | None = None) -> list[str]:
        """Errors in a state formula: literals and and/or/not over literals."""
        if not isinstance(e, list) or not e:
            return [f"cannot read {e!r}"]
        if e[0] in ("and", "or"):
            if len(e) == 1:
                return ["empty " + e[0]]
            return [x for part in e[1:] for x in self.check_formula(part, variables)]
        if e[0] == "not":
            if len(e) != 2:
                return ["not takes one literal"]
            return self.check_formula(e[1], variables)
        if any(isinstance(x, list) for x in e):
            return [f"{P.to_str(e)}: arguments must be object names"]
        return self.check_atom(tuple(e), variables)

    def check_step(self, name: str, args: list[str]) -> list[str]:
        d = self.domain()
        act = d.actions.get(name)
        if act is None:
            return [f"unknown action {name}"]
        if len(args) != len(act.params):
            return [f"{name} takes {len(act.params)} argument(s) "
                    f"({' '.join(v + ' - ' + t for v, t in act.params) or 'none'}), got {len(args)}"]
        errs = []
        for (v, t), a in zip(act.params, args):
            if a not in self.objects:
                errs.append(f"there is no object called {a}")
            elif not d.is_subtype(self.objects[a], t):
                errs.append(f"{a} is a {self.objects[a]}, but {v} of {name} must be a {t}")
        return errs

    def observers(self) -> list[str]:
        """What a ground observation can ask about: every predicate of the domain with its argument types."""
        return [f"({p} {' '.join(f'{v} - {t}' for v, t in ps)})".replace(" )", ")")
                for p, ps in self.domain().predicates.items()]

    # -------------------------------------------------------------------- what a step expects
    def step_literals(self, name: str, args: list[str]) -> tuple[list, list]:
        """(preconditions, effects) of a ground step, as (positive, atom) pairs: top-level literals only."""
        act = self.domain().actions.get(name)
        if act is None:
            return [], []
        b = {v: a for (v, _), a in zip(act.params, args)}
        return _bound_literals(act.pre, b), _bound_literals(act.eff, b)

    # -------------------------------------------------------------------- thinking a plan through
    def changing_state(self) -> frozenset:
        """The visible facts that actions change (not the ones only learned about, such as object properties)."""
        changing = self.added_predicates()
        return frozenset(a for a in self.visible if a[0] in changing)

    def imagined(self) -> "Model":
        """A copy whose state imagine() moves forward; this model is not changed."""
        m = copy.copy(self)
        m.revealed = set(self.revealed)
        return m

    def imagine(self, name: str, args: list[str]):
        pred = self.predicted(name, args)
        if pred is None:
            return
        add, dele = pred
        self.visible = frozenset((self.visible - dele) | add)
        self.revealed |= add | dele

    # -------------------------------------------------------------------- edits (undoable)
    def snapshot(self):
        return copy.deepcopy((self.edits, self.asserted, self.removed))

    def restore(self, snap):
        self.edits, self.asserted, self.removed = copy.deepcopy(snap)
        self._domain = None

    def changed(self):
        self._domain = None


def _adders(act, atom) -> list:
    """How an action's effect can add atom: a binding of all its parameters for each place it does, or None for
    a place where it may add it with arguments that are not its parameters (under forall)."""
    params = {v for v, _ in act.params}
    out = []

    def walk(e, bound_elsewhere):
        if not isinstance(e, list) or not e:
            return
        if e[0] == "and":
            for x in e[1:]:
                walk(x, bound_elsewhere)
        elif e[0] == "when":
            walk(e[2], bound_elsewhere)
        elif e[0] == "forall":
            walk(e[2], True)
        elif e[0] != "not" and e[0] == atom[0] and len(e) == len(atom):
            b = {}
            for x, a in zip(e[1:], atom[1:]):
                if isinstance(x, str) and x.startswith("?"):
                    if x not in params or b.get(x, a) != a:
                        if x not in params:
                            out.append(None)
                        return
                    b[x] = a
                elif x != a:
                    return
            out.append(b if set(b) == params else None)
    walk(act.eff, False)
    return out


def _substitute(f, b):
    if isinstance(f, list):
        if f and f[0] in ("exists", "forall"):
            inner = {k: v for k, v in b.items() if k not in f[1]}
            return [f[0], f[1], _substitute(f[2], inner)]
        return [_substitute(x, b) for x in f]
    return b.get(f, f)


def _bound_literals(f, b) -> list:
    out = []
    for c in conjuncts(f):
        try:
            pos, atom = literal_parts(c)
        except P.PDDLError:
            continue
        g = tuple(b.get(x, x) for x in atom)
        if any(x.startswith("?") for x in g) or g[0] == "=":
            continue
        out.append((pos, g))
    return out


def _descriptions(text: str) -> dict:
    """The comment lines right above each '(:action name' line, joined."""
    out, lines = {}, []
    for line in text.splitlines():
        s = line.strip()
        m = re.match(r"\(:action\s+([^\s)]+)", s, re.I)
        if s.startswith(";"):
            lines.append(s.lstrip(";").strip())
        else:
            if m and lines:
                out[m.group(1).lower()] = " ".join(" ".join(lines).replace("?actor ", "").replace('"', "").split())
            lines = []
    return out


def _header(text: str) -> str:
    """The domain text up to its first action (types, constants, predicates, comments)."""
    i = text.lower().find("(:action")
    return text[:i].rstrip() if i >= 0 else text.rstrip().rstrip(")")
