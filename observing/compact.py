"""Keeps the prompts small enough for a model with a small context window.

  domain_text   the whole domain in fewer tokens, still PDDL and with nothing left out: conditions that are written out
                again and again in the actions become :derived predicates, defined once
  problem_text  the whole problem, its facts on one line per predicate
  plain         a failed condition as a person would say it
  count         about how many tokens a text is (no tokenizer needed)
  Entries       a list in a prompt (objects, attempts, lessons, ...) that can be shortened: every entry gets the same
                room, so that a long one cannot push the others out

The rules here look only at the form and the age of what the robot already has, never at what might matter for the
problem: what is relevant is for the LLM to find out.
"""
from __future__ import annotations

import re

from bench import pddl as P

# ============================================================================================= counting and cutting

PIECE = re.compile(r"[A-Za-z]+|\d|[^\sA-Za-z\d]")


def count(text: str) -> int:
    """About how many tokens a text is: a little more than Qwen, Llama and GPT tokenizers give for these prompts."""
    n = 0.0
    for m in PIECE.finditer(text or ""):
        k = m.end() - m.start()
        n += 1 if k <= 7 else 1 + (k - 7) / 6
    return int(n * 0.94) + 1


def one_line(text: str) -> str:
    return " ".join((text or "").split())


def clip(text: str, tokens: int, middle: bool = False) -> str:
    """The text cut to about this many tokens: its beginning, or (middle) its beginning and its end."""
    text = text or ""
    n = count(text)
    if n <= tokens:
        return text
    keep = max(1, int(len(text) * tokens / n) - 4)
    if not middle:
        return text[:keep].rsplit(None, 1)[0] + " ..."
    head, tail = text[:keep * 2 // 5], text[-(keep - keep * 2 // 5):]
    return (head.rsplit(None, 1) or [""])[0] + " ... " + tail.split(None, 1)[-1]


class Entries:
    """Entries of a prompt slot. str() gives all of them; cut(n) gives them in about n tokens: each is shortened to an
    equal share, and only if the shares would be smaller than `least` are the oldest (first) entries left out."""

    def __init__(self, entries, empty: str = "(none)", sep: str = "\n", least: int = 25, middle: bool = False,
                 drop: bool = True):
        self.entries = [e for e in entries if e]
        self.empty, self.sep, self.least, self.middle, self.drop = empty, sep, least, middle, drop

    def __str__(self):
        return self.sep.join(self.entries) or self.empty

    def cut(self, tokens: int) -> "Entries":
        entries, left_out = list(self.entries), 0
        if self.drop:
            while len(entries) > 1 and tokens < self.least * len(entries) \
                    and sum(min(self.least, count(e)) for e in entries) > tokens:
                entries.pop(0)
                left_out += 1
        sizes = [count(e) for e in entries]
        share, room = 0, tokens
        for i, n in enumerate(sorted(sizes)):                # short entries leave their room to the long ones
            share = room // (len(sizes) - i)
            if n > share:
                break
            room -= n
            share = n
        out = [clip(e, max(8, share), self.middle) for e in entries]
        if left_out:
            out.insert(0, f"({left_out} older left out)")
        return Entries(out, self.empty, self.sep, self.least, self.middle, self.drop)


# ============================================================================================= facts


def false_facts(atoms) -> list[str]:
    """Facts known to be false, grouped: '(placed-at cup {table, shelf})' stands for one fact per name."""
    groups: dict[tuple, list] = {}
    for a in sorted(atoms):
        groups.setdefault(tuple(a[:-1]) if len(a) > 2 else (a[0],), []).append(a)
    out = []
    for key, group in groups.items():
        out.append(P.atom_str(group[0]) if len(group) == 1 else
                   "(" + " ".join(key) + " {" + ", ".join(a[-1] for a in group) + "})")
    return out


def facts_line(atoms) -> str:
    return " ".join(P.atom_str(a) for a in sorted(atoms))


GROUPED = "; (p {a, b} x) is short for (p a x) (p b x)."
GROUP_AT = 3          # facts that differ only in their first name are grouped from this many on


def grouped_line(atoms) -> str:
    """Facts of one predicate, those that differ only in their first name grouped: (placed-at {cup, pan} room)."""
    groups: dict[tuple, list] = {}
    for a in sorted(atoms):
        groups.setdefault((a[0],) + tuple(a[2:]) if len(a) > 1 else (a[0],), []).append(a)
    out = []
    for key, group in groups.items():
        if len(group) < GROUP_AT:
            out += [P.atom_str(a) for a in group]
        else:
            out.append("(" + " ".join([key[0], "{" + ", ".join(a[1] for a in group) + "}"] + list(key[1:])) + ")")
    return " ".join(out)


def problem_text(name: str, domain_name: str, objects: dict, atoms, goal) -> str:
    """P.write_problem with one line per type and per predicate. Comments it writes are kept."""
    full = P.write_problem(name, domain_name, objects, atoms, goal)
    notes = ["; " + " ".join(x.strip() for x in ln.split(";", 1)[::-1] if x.strip())
             for ln in full.splitlines() if ";" in ln]
    by_type: dict[str, list] = {}
    for o, t in sorted(objects.items()):
        by_type.setdefault(t, []).append(o)
    by_pred: dict[str, list] = {}
    for a in sorted(atoms):
        by_pred.setdefault(a[0], []).append(a)
    lines = notes + [f"(define (problem {name}) (:domain {domain_name})",
                     "(:objects " + " ".join(" ".join(os) + " - " + t for t, os in by_type.items()) + ")",
                     "(:init"] + [grouped_line(v) for v in by_pred.values()]
    if any("{" in ln for ln in lines[len(notes):]):
        lines.insert(0, GROUPED)
    return "\n".join(lines) + f")\n(:goal {P.to_str(goal) if goal else '(and)'}))\n"


# ============================================================================================= conditions said once

# name, its variable, what it stands for, how a person would say it. Applied in this order.
DERIVED = [
    ("lies-here", "(exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))",
     "{o} lies where the robot is"),
    ("within-reach", "(or (actor-at ?o) (lies-here ?o))",
     "the robot is at {o} or at the place where {o} lies"),
    ("near", "(or (holding ?o) (within-reach ?o))",
     "the robot holds {o}, or is at {o} or at the place where {o} lies"),
    ("wields", "(or (holding ?o) (exists (?y - physobj) (and (holding ?y) (connected ?y ?o))))",
     "the robot holds {o} or something connected to {o}"),
]
PATTERNS = [(name, P.parse_sexpr(body), words) for name, body, words in DERIVED]


def _match(pat, e, env: dict) -> dict | None:
    """The terms for the pattern's variables if e has its form (bound variables may have other names)."""
    if isinstance(pat, list):
        if not isinstance(e, list) or len(pat) != len(e):
            return None
        for p, x in zip(pat, e):
            env = _match(p, x, env)
            if env is None:
                return None
        return env
    if isinstance(e, list):
        return None
    if pat.startswith("?"):
        if pat in env:
            return env if env[pat] == e else None
        if e in env.values():
            return None
        return {**env, pat: e}
    return env if pat == e else None


def abbreviate(e, taken=()):
    """A formula with the conditions in DERIVED replaced by their names (never one of the names in taken)."""
    if not isinstance(e, list) or not e:
        return e
    e = [abbreviate(x, taken) for x in e]
    for name, pat, _ in PATTERNS:
        if name in taken or any(f"({t} " in P.to_str(pat) for t, _, _ in PATTERNS if t in taken):
            continue
        if pat[0] != "or":
            env = _match(pat, e, {})
            if env:
                return [name, env["?o"]]
        elif e[0] == "or":
            for x in e[1:]:                                  # both parts of the pattern, anywhere among the parts of e
                env = _match(pat[1], x, {})
                y = env and next((y for y in e[1:] if y is not x and _match(pat[2], y, env)), None)
                if y:
                    rest = [z for z in e[1:] if z is not x and z is not y]
                    e = ["or", [name, env["?o"]]] + rest
                    break
    return e[1] if e[0] == "or" and len(e) == 2 else e


def expand(e):
    """The opposite of abbreviate: the formula written out."""
    if not isinstance(e, list) or not e:
        return e
    for name, pat, _ in PATTERNS:
        if e[0] == name and len(e) == 2:
            return expand(_put(pat, e[1]))
    return [expand(x) for x in e]


def _put(pat, term):
    if isinstance(pat, list):
        return [_put(x, term) for x in pat]
    return term if pat == "?o" else pat


def _formulas(text: str):
    """(start, end) of the outermost (or ...) and (exists ...) in a text."""
    i = 0
    while True:
        m = re.compile(r"\((?:or|exists)\s").search(text, i)
        if not m:
            return
        depth, j = 0, m.start()
        for j in range(m.start(), len(text)):
            depth += (text[j] == "(") - (text[j] == ")")
            if depth == 0:
                break
        if depth:
            return
        yield m.start(), j + 1
        i = j + 1


def plain(text: str) -> str:
    """A message with the long conditions in it said in plain words."""
    out, last = [], 0
    for a, b in _formulas(text or ""):
        try:
            e = abbreviate(P.parse_sexpr(text[a:b]))
        except P.PDDLError:
            continue
        parts = e[1:] if e[0] == "or" else [e]
        out += [text[last:a], "(" + " OR ".join(_say(x) for x in parts) + ")"]
        last = b
    return "".join(out) + (text or "")[last:]


def _say(e) -> str:
    for name, _, words in PATTERNS:
        if isinstance(e, list) and e[0] == name:
            return words.replace("{o}", str(e[1]))
    return P.to_str(e)


# ============================================================================================= the domain


FREED = P.parse_sexpr("(forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))")
STAR = "(p *) means (p x) for every x: (not (p *)) ends all of them, before the effect's other facts become true."
FREE = "(frees-hand ?o) means: the hand that holds ?o is free and no longer holds it; (frees-hand *): every hand."
FREED_ALL = P.parse_sexpr("(forall (?o - physobj ?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))")
# effects that take two conjuncts side by side, each said once in "How to read it"
PAIRS = [
    ("takes-hand",
     P.parse_sexpr("(when (free left-hand) (and (in-hand ?o left-hand) (not (free left-hand))))"),
     P.parse_sexpr("(when (and (not (free left-hand)) (free right-hand)) (and (in-hand ?o right-hand) "
                   "(not (free right-hand))))"),
     "(takes-hand ?o) means: ?o goes into the left hand if it is free, else into the right hand, and that hand is no "
     "longer free."),
    ("actor-follows",
     P.parse_sexpr("(forall (?e - entity) (when (and (actor-at ?o) (placed-at ?o ?e)) (and (actor-at ?e) "
                   "(not (actor-at ?o)))))"),
     P.parse_sexpr("(forall (?b - physobj) (when (and (actor-at ?o) (on ?o ?b)) (and (actor-at ?b) "
                   "(not (actor-at ?o)))))"),
     "(actor-follows ?o) means: if the robot was at ?o, it is now at the place ?o was at and at what ?o was on, "
     "and no longer at ?o."),
]
DIFFERENT = "The parameters of an action are different objects."


def _pairs(typed: list) -> list:
    """[(variable, type)] of a typed list ['?a', '?b', '-', 't', ...]; type "" if none is given."""
    out, pending, i = [], [], 0
    while i < len(typed):
        if typed[i] == "-":
            out += [(v, typed[i + 1]) for v in pending]
            pending, i = [], i + 2
        else:
            pending.append(typed[i])
            i += 1
    return out + [(v, "") for v in pending]


def _typed(pairs, default: str = "") -> str:
    """'?a ?b - physobj ?h - hand' for [(?a, physobj), (?b, physobj), (?h, hand)]. If all have the default type,
    the type is left out."""
    if all(t in (default, "") for _, t in pairs):
        return " ".join(v for v, _ in pairs)
    out = []
    for i, (v, t) in enumerate(pairs):
        out.append(v)
        if i + 1 == len(pairs) or pairs[i + 1][1] != t:
            out += ["-", t]
    return " ".join(out)


def _shorten(e, default: str):
    """Quantifiers in fewer words (see STAR and FREE; the default type is left out)."""
    if not isinstance(e, list) or not e:
        return e
    if e[0] == "and":
        e = _pair_up(e)
    if e[0] == "forall" and isinstance(e[1], list):
        env = _match(FREED, e, {})
        if env:
            return ["frees-hand", env["?o"]]
        if _match(FREED_ALL, e, {}) is not None:
            return ["frees-hand", "*"]
        w, vs = e[2], [v for v, _ in _pairs(e[1])]
        if isinstance(w, list) and w[0] == "when" and w[2] == ["not", w[1]] and not any(
                isinstance(x, list) for x in w[1]) and all(w[1].count(v) == 1 for v in vs):
            return ["not", ["*" if x in vs else x for x in w[1]]]
    if e[0] in ("exists", "forall") and isinstance(e[1], list):
        return [e[0], _typed(_pairs(e[1]), default).split()] + [_shorten(x, default) for x in e[2:]]
    return [_shorten(x, default) for x in e]


def _pair_up(e: list) -> list:
    """An (and ...) with each pair of conjuncts in PAIRS replaced by its name."""
    parts = list(e[1:])
    for name, first, second, _ in PAIRS:
        for x in parts:
            env = _match(first, x, {})
            y = env and next((y for y in parts if y is not x and _match(second, y, env) is not None), None)
            if y is not None and env:
                i = parts.index(x)
                parts = [p for p in parts if p is not x and p is not y]
                parts.insert(i, [name, env["?o"]])
                break
    return ["and"] + parts


def _apart(act) -> list:
    """The conditions of an action that only say that two of its parameters differ."""
    pre = act.pre if act.pre and act.pre[0] == "and" else ["and", act.pre] if act.pre else ["and"]
    params = {v for v, _ in act.params}
    return [c for c in pre[1:] if isinstance(c, list) and c[0] == "not" and c[1][0] == "=" and set(c[1][1:]) <= params]


def domain_text(domain, header: str, names: dict, descriptions: dict) -> str:
    """The domain, whole. header: the file's text up to its first action; names: the actions' names as the file writes
    them; descriptions: the comments above the actions."""
    taken, acts = set(domain.predicates), list(domain.actions.values())
    types = [t for a in acts for _, t in a.params]
    default = max(sorted(set(types)), key=types.count) if types else ""
    several = [a for a in acts if len(a.params) > 1]
    differ = bool(several) and all(len(a.params) == 2 and _apart(a) for a in several)       # said once for all of them
    bodies = []
    for act in acts:
        pre, eff = act.pre, act.eff
        if differ and pre and _apart(act):
            rest = [c for c in (pre[1:] if pre[0] == "and" else [pre]) if c not in _apart(act)]
            pre = None if not rest else rest[0] if len(rest) == 1 else ["and"] + rest
        pre, eff = (P.to_str(_shorten(abbreviate(x, taken), default)) if x else "" for x in (pre, eff))
        name, about = names.get(act.name, act.name), descriptions.get(act.name, "")
        about = re.sub(rf"^{re.escape(name)}\s*:\s*", "", about, flags=re.I)      # the name is already there
        bodies.append(f"(:action {name} :parameters ({_typed(act.params, default)})"
                      + (f" ; {about}" if about and not _says_nothing_new(name, about) else "")
                      + (f"\n :precondition {pre}" if pre else "") + (f"\n :effect {eff}" if eff else "") + ")")
    text = "\n".join(bodies)
    used = {n for n, _, _ in PATTERNS if n not in taken and f"({n} " in text}
    for name, pat, _ in reversed(PATTERNS):                  # a definition may use an earlier one
        if name in used:
            used |= {n for n, _, _ in PATTERNS if f"({n} " in P.to_str(pat)}
    m = re.search(r"\(define\s*\(domain\s+[^)]*\)", header, re.I)
    out = [_comments(header, used), m.group(0) if m else "(define (domain robot)", _section(header, "types"),
           _section(header, "constants"),
           "(:predicates " + " ".join("(" + " ".join([p] + ([_typed(ps, default)] if ps else [])) + ")"
                                      for p, ps in domain.predicates.items()) + ")"]
    notes = ([f"A variable without a type is a {default}."] if default else []) + ([DIFFERENT] if differ else []) \
        + ([STAR] if " *" in text else []) + ([FREE] if "(frees-hand " in text else []) \
        + [words for name, _, _, words in PAIRS if f"({name} " in text] \
        + (["The :derived names are shorthand for conditions, not facts to expect or observe."] if used else [])
    out += ["; How to read it: " + " ".join(notes)] if notes else []
    out += [f"(:derived ({n} ?o) {P.to_str(_shorten(pat, default))})" for n, pat, _ in PATTERNS if n in used]
    return "\n".join(x for x in out + [text] if x) + ")\n"


FILLER = set("a an the of its it in on to from with hand hands is".split())


def _says_nothing_new(name: str, about: str) -> bool:
    """Whether an action's description only repeats its name ('opens ?o' for open)."""
    words = [w for w in re.findall(r"\??[a-z0-9-]+", about.lower()) if not w.startswith("?") and w not in FILLER]
    return all(name.lower().startswith(w.rstrip("s")[:5]) or w.rstrip("s") in name.lower() for w in words)


# sentences of the domain's comments that the prompt says elsewhere: (the :derived name that says it, or None for the
# background every prompt is sent with, bench.agent_utils.KNOWLEDGE_NOTE; the sentence)
SAID_ELSEWHERE = [
    ("near", re.compile(r'"near \?o" means:[^.]*\.\s*')),
    ("wields", re.compile(r"A tool assembly:[^.]*\.\s*")),
    (None, re.compile(r"Each action lists its usual preconditions and effects; in the real world it can have "
                      r"others\.\s*")),
]


def _comments(header: str, derived=()) -> str:
    """The comments above the domain: what its author says about reading it, less what is said elsewhere."""
    top = header[:header.find("(define")] if "(define" in header else ""
    text = " ".join(ln.strip().lstrip(";").strip() for ln in top.splitlines() if ln.strip().startswith(";"))
    for name, sentence in SAID_ELSEWHERE:
        if name is None or name in derived:
            text = sentence.sub("", text)
    return "; " + one_line(text) if text else ""


def _section(header: str, name: str) -> str:
    """A (:name ...) section of the header on one line, without comments."""
    text = "\n".join(ln.split(";", 1)[0] for ln in header.splitlines())
    a = text.find(f"(:{name}")
    if a < 0:
        return ""
    depth = 0
    for i in range(a, len(text)):
        depth += (text[i] == "(") - (text[i] == ")")
        if depth == 0:
            return one_line(text[a:i + 1])
    return ""
