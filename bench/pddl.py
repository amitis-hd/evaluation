"""Small, dependency-free PDDL parser and simulator.

Supported: :strips :typing :negative-preconditions :disjunctive-preconditions
:equality :conditional-effects :existential-preconditions :universal-preconditions
(and / or / not / imply / = / exists / forall in preconditions; and / not / when /
forall in effects). No numeric fluents, no durative actions.

Atoms are tuples of lowercase strings: ("inside", "lemon", "bag").
Formulas are kept as parsed s-expressions (nested lists of strings).
"""
from __future__ import annotations

import itertools
import re
from collections import deque
from dataclasses import dataclass, field

Atom = tuple


class PDDLError(Exception):
    pass


# --------------------------------------------------------------------------- parsing

def tokenize(text: str) -> list[str]:
    text = re.sub(r";[^\n]*", "", text).lower()
    return re.findall(r"\(|\)|[^\s()]+", text)


def parse_sexpr(text: str):
    tokens = tokenize(text)
    if not tokens:
        raise PDDLError("empty PDDL text")
    pos = 0

    def read():
        nonlocal pos
        if pos >= len(tokens):
            raise PDDLError("unexpected end of input (unbalanced parentheses?)")
        tok = tokens[pos]
        pos += 1
        if tok == "(":
            out = []
            while True:
                if pos >= len(tokens):
                    raise PDDLError("missing ')'")
                if tokens[pos] == ")":
                    pos += 1
                    return out
                out.append(read())
        if tok == ")":
            raise PDDLError("unexpected ')'")
        return tok

    expr = read()
    if pos != len(tokens):
        raise PDDLError("extra text after the closing ')'")
    return expr


def parse_typed_list(items: list) -> list[tuple[str, str]]:
    """`?a ?b - t ?c` -> [(?a, t), (?b, t), (?c, object)]."""
    out, pending, i = [], [], 0
    while i < len(items):
        tok = items[i]
        if isinstance(tok, list):
            raise PDDLError(f"unexpected list in typed list: {to_str(tok)}")
        if tok == "-":
            if i + 1 >= len(items) or isinstance(items[i + 1], list):
                raise PDDLError("'-' must be followed by a single type name ('either' is not supported)")
            out += [(p, items[i + 1]) for p in pending]
            pending = []
            i += 2
            continue
        pending.append(tok)
        i += 1
    out += [(p, "object") for p in pending]
    return out


def to_str(expr, binding: dict | None = None) -> str:
    if isinstance(expr, list):
        return "(" + " ".join(to_str(e, binding) for e in expr) + ")"
    if binding and expr in binding:
        return binding[expr]
    return expr


def atom_str(atom: Atom) -> str:
    return "(" + " ".join(atom) + ")"


def parse_atom(text: str) -> Atom:
    expr = parse_sexpr(text)
    if not isinstance(expr, list) or not expr or any(isinstance(x, list) for x in expr):
        raise PDDLError(f"not a ground atom: {text}")
    return tuple(expr)


@dataclass
class Action:
    name: str
    params: list[tuple[str, str]]
    pre: list | None
    eff: list | None


@dataclass
class Domain:
    name: str
    requirements: list[str]
    types: dict[str, str]                 # child -> parent
    constants: dict[str, str]             # name -> type
    predicates: dict[str, list[tuple[str, str]]]
    actions: dict[str, Action]
    text: str = ""

    def is_subtype(self, t: str, parent: str) -> bool:
        seen = set()
        while True:
            if t == parent or parent == "object":
                return True
            if t in seen or t not in self.types:
                return False
            seen.add(t)
            t = self.types[t]


@dataclass
class Problem:
    name: str
    domain_name: str
    objects: dict[str, str]
    init: set
    goal: list | None
    text: str = ""


def parse_domain(text: str) -> Domain:
    e = parse_sexpr(text)
    if not (isinstance(e, list) and len(e) >= 2 and e[0] == "define" and isinstance(e[1], list) and e[1][0] == "domain"):
        raise PDDLError("domain must start with (define (domain NAME) ...)")
    d = Domain(e[1][1], [], {}, {}, {}, {}, text)
    for sec in e[2:]:
        if not isinstance(sec, list) or not sec:
            raise PDDLError(f"bad domain section: {sec}")
        key = sec[0]
        if key == ":requirements":
            d.requirements = list(sec[1:])
        elif key == ":types":
            for child, parent in parse_typed_list(sec[1:]):
                d.types[child] = parent
        elif key == ":constants":
            d.constants.update(dict(parse_typed_list(sec[1:])))
        elif key == ":predicates":
            for p in sec[1:]:
                if not isinstance(p, list) or not p:
                    raise PDDLError(f"bad predicate: {p}")
                d.predicates[p[0]] = parse_typed_list(p[1:])
        elif key == ":action":
            name, body = sec[1], sec[2:]
            kv = {body[i]: body[i + 1] for i in range(0, len(body) - 1, 2)}
            params = parse_typed_list(kv.get(":parameters", []))
            pre = kv.get(":precondition")
            eff = kv.get(":effect")
            d.actions[name] = Action(name, params, pre or None, eff or None)
        elif key in (":functions", ":durative-action", ":derived"):
            raise PDDLError(f"{key} is not supported by this simulator")
        else:
            raise PDDLError(f"unknown domain section {key}")
    for t in set(d.types.values()) - set(d.types) - {"object"}:
        d.types[t] = "object"
    return d


def parse_problem(text: str) -> Problem:
    e = parse_sexpr(text)
    if not (isinstance(e, list) and len(e) >= 2 and e[0] == "define" and isinstance(e[1], list) and e[1][0] == "problem"):
        raise PDDLError("problem must start with (define (problem NAME) ...)")
    p = Problem(e[1][1], "", {}, set(), None, text)
    for sec in e[2:]:
        key = sec[0]
        if key == ":domain":
            p.domain_name = sec[1]
        elif key == ":objects":
            p.objects.update(dict(parse_typed_list(sec[1:])))
        elif key == ":init":
            for a in sec[1:]:
                if not isinstance(a, list) or any(isinstance(x, list) for x in a):
                    raise PDDLError(f"only positive ground atoms allowed in :init, got {to_str(a)}")
                p.init.add(tuple(a))
        elif key == ":goal":
            p.goal = sec[1]
        elif key in (":requirements", ":metric"):
            pass
        else:
            raise PDDLError(f"unknown problem section {key}")
    return p


# --------------------------------------------------------------------------- world

@dataclass
class StepResult:
    ok: bool
    state: frozenset
    error_kind: str = ""                  # unknown_action | bad_arguments | precondition
    message: str = ""
    failed_clauses: list = field(default_factory=list)   # (sexpr, binding)
    added: set = field(default_factory=set)
    deleted: set = field(default_factory=set)


class World:
    """A domain + problem pair that can be checked and simulated."""

    def __init__(self, domain: Domain, problem: Problem):
        self.domain, self.problem = domain, problem
        self.objects = dict(domain.constants)
        self.objects.update(problem.objects)
        self._by_type: dict[str, list[str]] = {}

    @classmethod
    def from_text(cls, domain_text: str, problem_text: str) -> "World":
        return cls(parse_domain(domain_text), parse_problem(problem_text))

    # -- helpers
    def objects_of(self, t: str) -> list[str]:
        if t not in self._by_type:
            self._by_type[t] = sorted(o for o, ot in self.objects.items() if self.domain.is_subtype(ot, t))
        return self._by_type[t]

    def initial_state(self) -> frozenset:
        return frozenset(self.problem.init)

    def _ground(self, tok, b):
        return b.get(tok, tok)

    def holds(self, f, state, b=None) -> bool:
        b = b or {}
        if f is None or f == []:
            return True
        op = f[0]
        if op == "and":
            return all(self.holds(x, state, b) for x in f[1:])
        if op == "or":
            return any(self.holds(x, state, b) for x in f[1:])
        if op == "not":
            return not self.holds(f[1], state, b)
        if op == "imply":
            return (not self.holds(f[1], state, b)) or self.holds(f[2], state, b)
        if op == "=":
            return self._ground(f[1], b) == self._ground(f[2], b)
        if op in ("exists", "forall"):
            vars_ = parse_typed_list(f[1])
            combos = itertools.product(*[self.objects_of(t) for _, t in vars_])
            test = any if op == "exists" else all
            return test(self.holds(f[2], state, {**b, **{v: o for (v, _), o in zip(vars_, c)}}) for c in combos)
        return tuple(self._ground(x, b) for x in f) in state

    def _effects(self, eff, state, b, adds, dels):
        if eff is None or eff == []:
            return
        op = eff[0]
        if op == "and":
            for x in eff[1:]:
                self._effects(x, state, b, adds, dels)
        elif op == "not":
            dels.add(tuple(self._ground(x, b) for x in eff[1]))
        elif op == "when":
            if self.holds(eff[1], state, b):
                self._effects(eff[2], state, b, adds, dels)
        elif op == "forall":
            vars_ = parse_typed_list(eff[1])
            for c in itertools.product(*[self.objects_of(t) for _, t in vars_]):
                self._effects(eff[2], state, {**b, **{v: o for (v, _), o in zip(vars_, c)}}, adds, dels)
        else:
            adds.add(tuple(self._ground(x, b) for x in eff))

    def _failed_clauses(self, pre, state, b):
        if pre is None:
            return []
        parts = pre[1:] if pre[0] == "and" else [pre]
        out = []
        for p in parts:
            if p and p[0] == "and":
                out += self._failed_clauses(p, state, b)
            elif not self.holds(p, state, b):
                out.append(p)
        return out

    def apply(self, state: frozenset, name: str, args: list[str]) -> StepResult:
        name, args = name.lower(), [a.lower() for a in args]
        act = self.domain.actions.get(name)
        if act is None:
            return StepResult(False, state, "unknown_action", f"there is no action called '{name}'")
        if len(args) != len(act.params):
            return StepResult(False, state, "bad_arguments",
                              f"'{name}' takes {len(act.params)} arguments "
                              f"({' '.join(v + ' - ' + t for v, t in act.params)}), got {len(args)}")
        for (v, t), a in zip(act.params, args):
            if a not in self.objects:
                return StepResult(False, state, "bad_arguments", f"there is no object called '{a}'")
            if not self.domain.is_subtype(self.objects[a], t):
                return StepResult(False, state, "bad_arguments",
                                  f"'{a}' is a {self.objects[a]}, but {v} of '{name}' must be a {t}")
        b = {v: a for (v, _), a in zip(act.params, args)}
        if not self.holds(act.pre, state, b):
            fc = [(c, b) for c in self._failed_clauses(act.pre, state, b)]
            return StepResult(False, state, "precondition", "preconditions not satisfied", fc)
        adds, dels = set(), set()
        self._effects(act.eff, state, b, adds, dels)
        new = frozenset((set(state) - dels) | adds)
        return StepResult(True, new, added=adds - set(state), deleted=(dels - adds) & set(state))

    def goal_reached(self, state) -> bool:
        return self.holds(self.problem.goal, state)

    # -- grounding / search
    def ground_actions(self):
        for act in self.domain.actions.values():
            pools = [self.objects_of(t) for _, t in act.params]
            for combo in itertools.product(*pools):
                yield act.name, list(combo)

    def bfs(self, state=None, max_nodes: int = 200_000):
        """Shortest plan from `state` to the goal.
        Returns (plan, status) with status in {"found", "unsolvable", "limit"}."""
        start = state if state is not None else self.initial_state()
        if self.goal_reached(start):
            return [], "found"
        grounded = list(self.ground_actions())
        parent = {start: None}
        q = deque([start])
        while q:
            s = q.popleft()
            for name, args in grounded:
                r = self.apply(s, name, args)
                if not r.ok or r.state in parent:
                    continue
                parent[r.state] = (s, (name, args))
                if self.goal_reached(r.state):
                    plan, cur = [], r.state
                    while parent[cur] is not None:
                        prev, step = parent[cur]
                        plan.append(step)
                        cur = prev
                    return plan[::-1], "found"
                if len(parent) >= max_nodes:
                    return None, "limit"
                q.append(r.state)
        return None, "unsolvable"


# --------------------------------------------------------------------------- writing

def write_problem(name: str, domain_name: str, objects: dict[str, str], atoms, goal,
                  notes: dict | None = None) -> str:
    """notes: atom -> comment, written after that atom (e.g. the scenario's words for a stated fact)."""
    by_type: dict[str, list[str]] = {}
    for o, t in sorted(objects.items()):
        by_type.setdefault(t, []).append(o)
    objs = "\n    ".join(" ".join(os) + " - " + t for t, os in by_type.items())
    notes = notes or {}
    init = "\n    ".join(atom_str(a) + (f"    ; {notes[a]}" if a in notes else "") for a in sorted(atoms))
    return (f"(define (problem {name})\n  (:domain {domain_name})\n"
            f"  (:objects\n    {objs})\n  (:init\n    {init})\n"
            f"  (:goal {to_str(goal) if goal else '(and)'}))\n")


STRICT_STEP = re.compile(r"^\(\s*[A-Za-z][\w-]*(\s+[A-Za-z0-9][\w-]*)*\s*\)$")


def parse_step(step, strict: bool = False) -> tuple[str, list[str]]:
    """'(press bag lemon bottle table)' or 'press bag ...' or ('press', [...]).
    strict=True accepts only the exact form '(action-name arg ...)'."""
    if isinstance(step, (tuple, list)) and len(step) == 2 and isinstance(step[1], (list, tuple)):
        return str(step[0]).lower(), [str(a).lower() for a in step[1]]
    if strict and not STRICT_STEP.match(str(step).strip()):
        raise PDDLError(f"syntax error: {str(step).strip()[:120]!r} is not of the form (action-name arg1 arg2 ...)")
    s = str(step).strip()
    s = re.sub(r"^\s*\d+\s*[:.)]\s*", "", s)          # "1: (a b)" / "1. (a b)"
    if not s.startswith("("):
        s = "(" + s + ")"
    e = parse_sexpr(s)
    if not isinstance(e, list) or not e or any(isinstance(x, list) for x in e):
        raise PDDLError(f"not a ground action: {step}")
    return e[0], list(e[1:])


def step_str(name: str, args: list[str]) -> str:
    return "(" + " ".join([name] + list(args)) + ")"


def extract_plan(text: str) -> list[str]:
    """Pull ground actions out of free LLM text: every line that looks like '(name args...)'."""
    out = []
    for line in text.splitlines():
        line = line.strip().strip("`").strip()
        line = re.sub(r"^\s*(\d+\s*[:.)]|[-*])\s*", "", line)
        m = re.match(r"^\(([^()]+)\)", line)
        if m:
            out.append("(" + " ".join(m.group(1).split()).lower() + ")")
    return out


# --------------------------------------------------------------------------- FF compatibility
# FF / Metric-FF accept an effect only in this shape (see make_effects() in FF's parse.c):
#   (and ITEM*)   ITEM = literal | (and literal*) | (forall (?v - t) ... ITEM') | (when GD (and literal*))
#   ITEM' (inside forall) = literal | (and literal*) | (when GD (and literal*))
# where a literal is an atom or (not atom).

def _is_literal(e) -> bool:
    if not isinstance(e, list) or not e:
        return False
    if e[0] == "not":
        return len(e) == 2 and isinstance(e[1], list) and e[1] and e[1][0] not in (
            "and", "or", "not", "forall", "exists", "when", "imply")
    return e[0] not in ("and", "or", "not", "forall", "exists", "when", "imply")


def _is_conj_of_literals(e) -> bool:
    return _is_literal(e) or (isinstance(e, list) and e and e[0] == "and" and all(_is_literal(x) for x in e[1:]))


def ff_effect_problems(eff) -> list[str]:
    """Reasons FF would reject this effect (empty list = accepted)."""
    if eff is None or eff == []:
        return []
    items = eff[1:] if eff[0] == "and" else [eff]
    bad = []
    for it in items:
        if _is_conj_of_literals(it):
            continue
        j = it
        while isinstance(j, list) and j and j[0] == "forall":
            j = j[2]
        if isinstance(j, list) and j and j[0] == "when":
            if not _is_conj_of_literals(j[2]):
                bad.append(f"a 'when' may only contain literals: {to_str(it)[:120]}")
            continue
        if j is not it and _is_conj_of_literals(j):
            continue
        bad.append(f"nested structure FF cannot read: {to_str(it)[:120]}")
    return bad


def _vars_in(e) -> set:
    if isinstance(e, list):
        return set().union(*[_vars_in(x) for x in e]) if e else set()
    return {e} if isinstance(e, str) and e.startswith("?") else set()


def _rename(e, old, new):
    if isinstance(e, list):
        return [_rename(x, old, new) for x in e]
    return new if e == old else e


def normalize_effect(eff):
    """Rewrite any effect into the flat shape FF accepts (same meaning)."""
    counter = [0]
    out = []   # (typed var list, condition or None, literal)

    def walk(e, qvars, cond):
        if e is None or e == []:
            return
        op = e[0] if isinstance(e, list) and e else None
        if op == "and":
            for x in e[1:]:
                walk(x, qvars, cond)
        elif op == "forall":
            tl = parse_typed_list(e[1])
            body = e[2]
            used = _vars_in(cond) | {v for v, _ in qvars}
            new_tl = []
            for v, t in tl:                       # avoid capturing variables of outer conditions
                if v in used:
                    counter[0] += 1
                    nv = f"{v}-{counter[0]}"
                    body = _rename(body, v, nv)
                    v = nv
                new_tl.append((v, t))
            walk(body, qvars + new_tl, cond)
        elif op == "when":
            c = e[1] if cond is None else ["and", cond, e[1]]
            walk(e[2], qvars, c)
        else:
            out.append((qvars, cond, e))

    walk(eff, [], None)
    groups, order = {}, []
    for qvars, cond, lit in out:
        key = (tuple(qvars), to_str(cond) if cond is not None else "")
        if key not in groups:
            groups[key] = (qvars, cond, [])
            order.append(key)
        groups[key][2].append(lit)
    items = []
    for key in order:
        qvars, cond, lits = groups[key]
        if not qvars and cond is None:
            items += lits
            continue
        body = lits[0] if len(lits) == 1 and cond is None else ["and"] + lits
        if cond is not None:
            body = ["when", cond, body]
        for v, t in reversed(qvars):              # one variable per forall, as FF prefers
            body = ["forall", [v, "-", t], body]
        items.append(body)
    return ["and"] + items
