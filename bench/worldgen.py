"""Turn a natural-language problem into four PDDL files, check them, and cache them.

worlds/<id>/
    oracle_domain.pddl    ground truth physics; plans are judged against this
    oracle_problem.pddl   ground truth initial state, including hidden facts
    agent_domain.pddl     what the prompt reveals about how actions work
    agent_problem.pddl    what the prompt reveals about the initial state (same goal)
    meta.json             prompt, assumptions, solvable, gold plan, quality checks, validation

Files are never overwritten unless you pass --regenerate, so you can hand-edit them.
"""
from __future__ import annotations

import json
import re
from pathlib import Path

from . import pddl as P

FILES = ["oracle_domain.pddl", "oracle_problem.pddl", "agent_domain.pddl", "agent_problem.pddl"]

SYSTEM_PROMPT = r"""You turn everyday creative problem-solving puzzles into PDDL worlds that can be simulated.
For each puzzle you write FOUR PDDL files and some metadata, returned as one JSON object.

ORACLE files = the complete, unambiguous ground truth. A plan is correct if and only if it
works in the oracle world. Resolve every ambiguity of the puzzle (e.g. "is the lemon already
cut?", "are hands and a table available?") and list each resolution in "assumptions".
Encode real physics: things that a careless solver would get wrong must fail here
(e.g. a lemon does not fit through a small bottle opening; a fork cannot cut a lemon in half).

AGENT files = only what a person reading the puzzle knows.
- Same :types, same action names, same parameter lists as the oracle.
- Same goal as the oracle problem, written identically.
- Agent predicates are a subset of oracle predicates (same names and argument types).
- Agent objects are a subset of oracle objects (same types).
- Agent :init is a subset of oracle :init: only facts stated in, or obvious from, the puzzle.
- Agent action preconditions/effects only include what is obvious from the puzzle and common
  sense. Leave out non-obvious conditions and side effects that the oracle has
  (e.g. the oracle says pressing a bag that has a hole leaks the juice; the agent domain does not).
  The difference between agent and oracle is the hidden information a solver must discover.

MODELLING RULES (important - the benchmark measures creativity, so do not give the answer away):
- Use GENERIC, property-based actions that apply to many objects: pierce, cut, press, roll,
  put-in, pour, attach, poke-hole, tie, ... with preconditions on object PROPERTIES
  (e.g. (sharp-points ?tool), (rigid ?tool), (has-blade ?tool), (flexible ?container),
  (wide-opening ?container)). Never write solution-specific actions such as
  "squeeze-lemon-in-bag-with-bottle".
- Include actions for the obvious-but-wrong approaches too, so wrong plans fail on a
  precondition instead of on an unknown action name.
- Add implicit objects a person would have (hands, a table/surface, the target object) only when
  natural, and list them in assumptions.
- Use only these requirements: :strips :typing :negative-preconditions :disjunctive-preconditions
  :equality :conditional-effects :existential-preconditions :universal-preconditions.
  No numeric fluents, no durative actions, no derived predicates, no "either" types.
- :init contains only positive ground atoms (closed world: everything else is false).
- Use lowercase names with hyphens. Every predicate used must be declared; every object typed.
- Keep it small: at most ~15 actions, ~25 predicates, ~12 objects.

If the puzzle is unsolvable with the given items, make the oracle world have no solution and say
why in "unsolvable_reason". If it is solvable, give a "gold_plan" that reaches the oracle goal.

Return JSON with exactly these keys:
{
 "assumptions": ["..."],
 "oracle_domain": "(define (domain NAME-oracle) ...)",
 "oracle_problem": "(define (problem ...) (:domain NAME-oracle) ...)",
 "agent_domain": "(define (domain NAME-agent) ...)",
 "agent_problem": "(define (problem ...) (:domain NAME-agent) ...)",
 "solvable": true,
 "unsolvable_reason": "",
 "gold_plan": ["(action arg1 arg2)", "..."],
 "quality_checks": ["(not (seeds-on seafood))"],
 "hidden_information": ["what the agent does not know, in words"]
}
"quality_checks" are optional soft conditions on the final state that make a solution better
(not required for success)."""


def sanitize_id(s: str) -> str:
    return re.sub(r"[^a-zA-Z0-9_.-]+", "_", str(s)).strip("_") or "problem"


# --------------------------------------------------------------------------- validation

def validate(texts: dict[str, str], meta: dict, bfs_limit: int = 200_000) -> dict:
    errors, warnings, info = [], [], {}
    try:
        od = P.parse_domain(texts["oracle_domain.pddl"])
        op = P.parse_problem(texts["oracle_problem.pddl"])
        ad = P.parse_domain(texts["agent_domain.pddl"])
        ap = P.parse_problem(texts["agent_problem.pddl"])
    except P.PDDLError as e:
        return {"ok": False, "errors": [f"parse error: {e}"], "warnings": [], "info": {}}

    if op.domain_name != od.name:
        errors.append(f"oracle problem says (:domain {op.domain_name}) but the oracle domain is {od.name}")
    if ap.domain_name != ad.name:
        errors.append(f"agent problem says (:domain {ap.domain_name}) but the agent domain is {ad.name}")

    for name, args in ad.predicates.items():
        if name not in od.predicates:
            errors.append(f"agent predicate '{name}' is not in the oracle domain")
        elif len(args) != len(od.predicates[name]):
            errors.append(f"predicate '{name}' has different arity in agent and oracle")
    for name, act in ad.actions.items():
        oa = od.actions.get(name)
        if oa is None:
            errors.append(f"agent action '{name}' is not in the oracle domain")
        elif [t for _, t in act.params] != [t for _, t in oa.params]:
            errors.append(f"action '{name}' has different parameters in agent and oracle")
    for name in od.actions:
        if name not in ad.actions:
            warnings.append(f"oracle action '{name}' is hidden from the agent (not in the agent domain)")
    for t in ad.types:
        if t not in od.types:
            errors.append(f"agent type '{t}' is not in the oracle domain")

    for o in op.objects:
        if o in od.constants:
            errors.append(f"object '{o}' has the name of a domain constant; rename it")
    for o, t in ap.objects.items():
        if o not in op.objects and o not in od.constants:
            errors.append(f"agent object '{o}' is not in the oracle problem")
        elif op.objects.get(o, od.constants.get(o)) != t:
            errors.append(f"object '{o}' has a different type in agent and oracle")
    extra = ap.init - op.init
    if extra:
        errors.append("agent :init has facts that are false in the oracle: " + ", ".join(map(P.atom_str, sorted(extra))))
    if P.to_str(ap.goal) != P.to_str(op.goal):
        errors.append(f"goals differ: agent {P.to_str(ap.goal)} vs oracle {P.to_str(op.goal)}")

    for label, d, p in (("oracle", od, op), ("agent", ad, ap)):
        w = P.World(d, p)
        for a in p.init:
            if a[0] not in d.predicates:
                errors.append(f"{label} :init uses undeclared predicate '{a[0]}'")
            elif len(a) - 1 != len(d.predicates[a[0]]):
                errors.append(f"{label} :init atom {P.atom_str(a)} has the wrong number of arguments")
            for x in a[1:]:
                if x not in w.objects:
                    errors.append(f"{label} :init atom {P.atom_str(a)} uses unknown object '{x}'")
        errors += [f"{label}: {e}" for e in _check_formulas(d)]

    # limits compiled into a standard FF / Metric-FF (ff.h)
    for label, d, p in (("oracle", od, op), ("agent", ad, ap)):
        if len(d.predicates) > 50:
            errors.append(f"{label} domain has {len(d.predicates)} predicates; FF allows at most 50 (MAX_PREDICATES)")
        if len(d.types) + 1 > 50:
            errors.append(f"{label} domain has {len(d.types)} types; FF allows at most 50 (MAX_TYPES)")
        for name, args in d.predicates.items():
            if len(args) > 5:
                errors.append(f"{label} predicate '{name}' has {len(args)} arguments; FF allows at most 5 (MAX_ARITY)")
        if len(d.constants) + len(p.objects) > 2000:
            errors.append(f"{label} has more than 2000 objects and constants (MAX_CONSTANTS)")
    info["predicates"] = {"oracle": len(od.predicates), "agent": len(ad.predicates)}

    # FF / Metric-FF only read effects in a restricted shape
    for label, d in (("oracle", od), ("agent", ad)):
        for a in d.actions.values():
            for why in P.ff_effect_problems(a.eff):
                errors.append(f"{label} action '{a.name}' would be rejected by FF: {why}")
            n = _forall_depth(a.eff)
            if n >= 4:
                warnings.append(f"{label} action '{a.name}' has an effect quantified over {n} variables; "
                                "Metric-FF 2.1 has crashed on such effects (keep it to 3 or fewer)")

    if errors:
        return {"ok": False, "errors": errors, "warnings": warnings, "info": info}

    oracle = P.World(od, op)

    # solvability of the ORACLE, checked by a classical planner (FF / Metric-FF if selected, else
    # Fast Downward); without FF, falls back to breadth-first search if Fast Downward is missing
    from . import planner as PL
    plan, status = PL.solve(texts["oracle_domain.pddl"], texts["oracle_problem.pddl"])
    info["planner"] = PL.name()
    if status.startswith("error") and PL.FF_BIN and "FF crashed" in status:
        # a crash is a bug in FF, not in the world: like a timeout, a working gold plan can settle it
        info["ff_crash"] = status
        status = "crashed"
    elif status.startswith("error") and PL.FF_BIN:        # FF was asked for: do not silently replace it
        errors.append(f"FF could not check the oracle ({status})")
        status = "error"
    elif status.startswith("error"):
        warnings.append(f"Fast Downward unavailable ({status}); using breadth-first search")
        bplan, status = oracle.bfs(max_nodes=bfs_limit)
        plan = [P.step_str(n, a) for n, a in bplan] if bplan is not None else None
        info["planner"] = "breadth-first search"
    info["oracle_search"] = status
    info["oracle_plan"] = plan
    if plan is not None:      # replay the planner's plan in our own simulator as a cross-check
        s = oracle.initial_state()
        for step in plan:
            r = oracle.apply(s, *P.parse_step(step))
            if not r.ok:
                errors.append(f"simulator disagrees with the planner at {step}: {r.message}")
                break
            s = r.state
        else:
            if not oracle.goal_reached(s):
                errors.append("simulator says the planner's plan does not reach the goal")
    claimed = bool(meta.get("solvable", True))
    if status == "found" and not claimed:
        errors.append("meta says unsolvable but the planner found: " + " ".join(plan))
    if status == "unsolvable" and claimed:
        errors.append("meta says solvable but the planner proves the oracle goal is unreachable")
    stopped = status in ("limit", "timeout", "crashed")   # decided below: a working gold plan settles it
    if status == "found" and len(plan) == 0:
        errors.append("the goal is already true in the oracle initial state")

    gold = meta.get("gold_plan") or []
    if claimed and gold:
        s = oracle.initial_state()
        for i, step in enumerate(gold, 1):
            try:
                n, a = P.parse_step(step)
            except P.PDDLError as e:
                errors.append(f"gold plan step {i} cannot be parsed: {e}")
                break
            r = oracle.apply(s, n, a)
            if not r.ok:
                why = r.message + ("" if not r.failed_clauses else ": " + "; ".join(P.to_str(c, b) for c, b in r.failed_clauses))
                errors.append(f"gold plan step {i} {step} fails in the oracle: {why}")
                break
            s = r.state
        else:
            if not oracle.goal_reached(s):
                errors.append("gold plan runs but does not reach the oracle goal")
            elif stopped:
                warnings.append(f"planner stopped ({status}); solvability confirmed by the gold plan instead")
                stopped = False
    if stopped:
        errors.append(f"planner stopped ({status}); solvability not confirmed")

    for q in meta.get("quality_checks") or []:
        try:
            P.parse_sexpr(q)
        except P.PDDLError as e:
            errors.append(f"quality check {q!r} cannot be parsed: {e}")

    info["hidden_init_facts"] = [P.atom_str(a) for a in sorted(op.init - ap.init)]
    info["oracle_only_predicates"] = sorted(set(od.predicates) - set(ad.predicates))
    return {"ok": not errors, "errors": errors, "warnings": warnings, "info": info}


def _forall_depth(eff) -> int:
    """Most variables any effect is quantified over (nested foralls add up)."""
    if not isinstance(eff, list) or not eff:
        return 0
    if eff[0] == "forall":
        return len(P.parse_typed_list(eff[1])) + _forall_depth(eff[2])
    if eff[0] in ("and", "when"):
        return max((_forall_depth(x) for x in eff[1:]), default=0)
    return 0


def _check_formulas(d: P.Domain) -> list[str]:
    errs = []

    def walk(f, params, where):
        if f is None or f == [] or not isinstance(f, list):
            return
        op = f[0]
        if op in ("and", "or", "not", "imply"):
            for x in f[1:]:
                walk(x, params, where)
        elif op in ("exists", "forall"):
            walk(f[2], {**params, **dict(P.parse_typed_list(f[1]))}, where)
        elif op == "when":
            walk(f[1], params, where)
            walk(f[2], params, where)
        elif op == "=":
            pass
        else:
            if op not in d.predicates:
                errs.append(f"{where} uses undeclared predicate '{op}'")
            elif len(f) - 1 != len(d.predicates[op]):
                errs.append(f"{where} uses ({op} ...) with {len(f) - 1} arguments, declared with {len(d.predicates[op])}")
            for i, x in enumerate(f[1:]):
                if isinstance(x, str) and x.startswith("?") and x not in params:
                    errs.append(f"{where} uses unbound variable {x}")
                    continue
                if isinstance(x, str) and not x.startswith("?") and x not in d.constants:
                    errs.append(f"{where} uses '{x}', which is not a parameter or a declared constant")
                    continue
                # FF refuses an argument whose type is not the declared type or one of its subtypes
                if op in d.predicates and i < len(d.predicates[op]) and isinstance(x, str):
                    have = params[x] if x.startswith("?") else d.constants[x]
                    want = d.predicates[op][i][1]
                    if not d.is_subtype(have, want):
                        errs.append(f"{where}: in ({op} ...), {x} is a {have} but argument {i + 1} must be a {want}")

    for a in d.actions.values():
        ps = dict(a.params)
        walk(a.pre, ps, f"action '{a.name}' precondition")
        walk(a.eff, ps, f"action '{a.name}' effect")
    return errs


# --------------------------------------------------------------------------- cache + generation

def world_dir(worlds_root: Path, pid: str) -> Path:
    return Path(worlds_root) / sanitize_id(pid)


def load_world(d: Path) -> tuple[dict, dict] | None:
    if not all((d / f).exists() for f in FILES) or not (d / "meta.json").exists():
        return None
    texts = {f: (d / f).read_text() for f in FILES}
    meta = json.loads((d / "meta.json").read_text())
    return texts, meta


def save_world(d: Path, texts: dict, meta: dict):
    d.mkdir(parents=True, exist_ok=True)
    for f in FILES:
        (d / f).write_text(texts[f].strip() + "\n")
    (d / "meta.json").write_text(json.dumps(meta, indent=2))


def get_world(pid: str, prompt: str, hints: dict, worlds_root: Path, llm=None,
              regenerate: bool = False, max_attempts: int = 3, log=print) -> tuple[dict, dict]:
    """Load the cached world for `pid`, or generate it with the LLM (once)."""
    d = world_dir(worlds_root, pid)
    cached = None if regenerate else load_world(d)
    if cached:
        texts, meta = cached
        meta["validation"] = validate(texts, meta)      # re-check, in case of hand edits
        (d / "meta.json").write_text(json.dumps(meta, indent=2))
        return texts, meta
    if llm is None:
        raise RuntimeError(f"no cached world for '{pid}' in {d} and no LLM configured")

    user = f"Puzzle:\n{prompt}\n"
    if hints:
        user += "\nReference information from the dataset (make the oracle consistent with it):\n"
        user += "\n".join(f"- {k}: {v}" for k, v in hints.items() if str(v).strip())
    messages = [{"role": "system", "content": SYSTEM_PROMPT}, {"role": "user", "content": user}]

    last = None
    for attempt in range(1, max_attempts + 1):
        raw = llm.chat(messages, json_mode=True)
        try:
            out = json.loads(raw)
            texts = {"oracle_domain.pddl": out["oracle_domain"], "oracle_problem.pddl": out["oracle_problem"],
                     "agent_domain.pddl": out["agent_domain"], "agent_problem.pddl": out["agent_problem"]}
        except (json.JSONDecodeError, KeyError, TypeError) as e:
            out, texts = {}, None
            v = {"ok": False, "errors": [f"response is not the requested JSON: {e}"], "warnings": [], "info": {}}
        meta = {k: out.get(k) for k in ("assumptions", "solvable", "unsolvable_reason", "gold_plan",
                                         "quality_checks", "hidden_information")}
        meta.update({"id": pid, "prompt": prompt, "hints": hints, "source": "llm",
                     "model": llm.model, "attempts": attempt})
        if texts:
            v = validate(texts, meta)
        meta["validation"] = v
        last = (texts, meta)
        if v["ok"]:
            break
        log(f"  [{pid}] attempt {attempt}: {len(v['errors'])} problem(s), asking the model to fix them")
        messages += [{"role": "assistant", "content": raw},
                     {"role": "user", "content": "The world has these problems. Return the full corrected JSON.\n- "
                      + "\n- ".join(v["errors"])}]
    texts, meta = last
    if texts:
        save_world(d, texts, meta)
    else:
        d.mkdir(parents=True, exist_ok=True)
        (d / "meta.json").write_text(json.dumps(meta, indent=2))
    return texts or {}, meta
