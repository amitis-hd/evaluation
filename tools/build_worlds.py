#!/usr/bin/env python3
"""Build and validate worlds.

Each world folder holds:
  oracle_ext.pddl      task-specific refinements of the shared actions (oracle only)
  oracle_problem.pddl  the full truth; lines ending in "; @hidden" are left out for the agent.
                       Object properties and states, (has-property ..) and (in-state ..), are left
                       out too, unless the scenario text says them: mark such a line "; @stated".
  meta.json            prompt, assumptions, solvable, gold plan, quality checks

From these the script writes:
  agent_domain.pddl    = shared/everyday_domain.pddl, plus the declaration of every oracle-only predicate
                         that has a "; @stated" fact in oracle_problem.pddl (a restriction the scenario
                         states, e.g. "the book cannot be used as a door stopper" -> (damaged-by book door)).
                         Only the predicate is shown, with its comment; what it does stays in the oracle.
  oracle_domain.pddl   = shared domain + the refinements in oracle_ext.pddl
  agent_problem.pddl   = oracle_problem.pddl without hidden lines and unstated properties

oracle_ext.pddl format:
  (define (extension NAME)
    (:predicates ...)                 ; oracle-only predicates
    (:refine ACTION
       :precondition F                ; added to the generic precondition (and)
       :effect E                      ; added to the generic effect
       :replace-effect E))            ; or: replaces the generic effect

  python tools/build_worlds.py worlds            # all worlds
  python tools/build_worlds.py worlds 310 314    # selected ids
  python tools/build_worlds.py --ff ~/Metric-FF/ff worlds 310   # check with FF / Metric-FF
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
from bench import pddl as P       # noqa: E402
from bench import worldgen as W   # noqa: E402

SHARED = ROOT / "shared" / "everyday_domain.pddl"


PROPERTY_ATOM = re.compile(r"\((?:has-property|in-state)\s+[^()]*\)")


def derive_problem(text: str) -> str:
    """Agent problem: drop @hidden lines, and object properties/states the scenario does not state."""
    out, in_goal = [], False
    for l in text.splitlines():
        if re.search(r";\s*@hidden\b", l):
            continue
        in_goal = in_goal or "(:goal" in l.split(";")[0]      # only the initial facts are filtered
        if not in_goal and not re.search(r";\s*@stated\b", l) and PROPERTY_ATOM.search(l.split(";")[0]):
            code, _, comment = l.partition(";")
            code = PROPERTY_ATOM.sub("", code)
            if not code.strip():
                continue
            l = code.rstrip() + ((" ;" + comment) if comment else "")
        out.append(l)
    return re.sub(r"(\S+)-oracle\b", r"\1-agent", "\n".join(out)) + "\n"


def derive(text: str) -> str:
    out = [l for l in text.splitlines() if not re.search(r";\s*@hidden\b", l)]
    return re.sub(r"(\S+)-oracle\b", r"\1-agent", "\n".join(out)) + "\n"


def stated_predicates(ext_text: str, problem_text: str) -> list[str]:
    """Declaration lines (with their comments) of the oracle-only predicates the scenario states a fact of."""
    stated = {m.group(1).lower() for m in re.finditer(r"^\s*\((\S+)[^;]*;\s*@stated\b", problem_text, re.M)}
    start = ext_text.find("(:predicates")
    if start < 0:
        return []
    depth, end = 0, start
    for end in range(start, len(ext_text)):                 # the end of the (:predicates ...) section
        depth += {"(": 1, ")": -1}.get(ext_text[end], 0)
        if depth == 0:
            break
    section = ext_text[start + len("(:predicates"):end + 1]
    tail = ext_text[end + 1:].split("\n", 1)[0]              # the comment after its closing paren
    shared = {n.lower() for n in re.findall(r"\(([^\s()]+)\s+\?", SHARED.read_text())}
    ext_text = section + tail
    out = []
    for m in re.finditer(r"\(([^\s()]+)((?:\s+\?[^\s()]+(?:\s+-\s+[^\s()]+)?)+)\)\)?[ \t]*(;[^\n]*)?", ext_text):
        name = m.group(1).lower()
        if name in stated and name not in shared and not any(l.split(";")[0].strip().startswith("(" + name + " ") for l in out):
            out.append(f"    ({m.group(1)}{m.group(2)})" + (f"   {m.group(3)}" if m.group(3) else ""))
    return out


def with_predicates(domain_text: str, decls: list[str]) -> str:
    """domain_text with decls added at the end of its (:predicates ...) section."""
    if not decls:
        return domain_text
    lines = domain_text.splitlines()
    start = next(i for i, l in enumerate(lines) if "(:predicates" in l)
    end = next(i for i in range(start + 1, len(lines)) if lines[i].strip() == ")")
    block = ["    ; --- stated in the scenario for this problem (what they do is not modelled for the agent)"] + decls
    return "\n".join(lines[:end] + block + lines[end:]) + "\n"


def fmt(e, indent=0, width=100) -> str:
    """Pretty-print an s-expression."""
    flat = P.to_str(e)
    if not isinstance(e, list) or len(flat) + indent <= width:
        return flat
    pad = " " * (indent + 2)
    head = e[0] if e and not isinstance(e[0], list) else None
    if head in ("forall", "exists", "when"):
        first = P.to_str(e[1])
        rest = "\n".join(pad + fmt(x, indent + 2, width) for x in e[2:])
        return f"({head} {first}\n{rest})"
    if head is not None:
        rest = "\n".join(pad + fmt(x, indent + 2, width) for x in e[1:])
        return f"({head}\n{rest})"
    return "(" + "\n".join(pad + fmt(x, indent + 2, width) for x in e) + ")"


def _rename(e, mapping):
    if isinstance(e, list):
        return [_rename(x, mapping) for x in e]
    return mapping.get(e, e)


def mirror_put_under(refines: dict):
    """(putUnder ?under ?over) ends in the same arrangement as (putOn ?over ?under): ?over rests on ?under.
    So every task-specific rule a world gives putOn (a placement it forbids, a goal it achieves, a thing it
    breaks) is given to putUnder too, with ?top -> ?over and ?bottom -> ?under. A world can still add its
    own (:refine putUnder ...); both apply."""
    r = refines.get("puton")                 # the parser lowercases names
    if not r:
        return
    if ":replace-effect" in r:
        raise P.PDDLError("a :replace-effect on putOn cannot be mirrored onto putUnder; refine putUnder by hand")
    m = {k: _rename(v, {"?top": "?over", "?bottom": "?under"}) for k, v in r.items()}
    own = refines.setdefault("putunder", {})
    for k, v in m.items():
        own[k] = ["and", own[k], v] if k in own else v


def merge(shared_text: str, ext_text: str) -> str:
    dom = P.parse_sexpr(shared_text)
    ext = P.parse_sexpr(ext_text)
    if not (isinstance(ext, list) and ext[0] == "define" and ext[1][0] == "extension"):
        raise P.PDDLError("oracle_ext.pddl must start with (define (extension NAME) ...)")
    extra_preds, refines = [], {}
    for sec in ext[2:]:
        if sec[0] == ":predicates":
            extra_preds += sec[1:]
        elif sec[0] == ":refine":
            body = sec[2:]
            refines[sec[1]] = {body[i]: body[i + 1] for i in range(0, len(body) - 1, 2)}
        else:
            raise P.PDDLError(f"unknown extension section {sec[0]}")
    mirror_put_under(refines)
    names = set()
    for sec in dom[2:]:
        if sec[0] == ":predicates":
            sec.extend(extra_preds)
        if sec[0] == ":action":
            names.add(sec[1])
            r = refines.get(sec[1])
            if not r:
                continue
            kv = {sec[i]: i for i in range(2, len(sec), 2)}
            if ":precondition" in r:
                i = kv[":precondition"] + 1
                old = sec[i] if sec[i] else ["and"]
                sec[i] = ["and", old, r[":precondition"]]
            if ":replace-effect" in r:
                sec[kv[":effect"] + 1] = r[":replace-effect"]
            if ":effect" in r:
                i = kv[":effect"] + 1
                sec[i] = ["and", sec[i], r[":effect"]]
    for sec in dom[2:]:                     # flatten every effect into the shape FF accepts
        if sec[0] == ":action":
            kv = {sec[i]: i for i in range(2, len(sec), 2)}
            if ":effect" in kv:
                sec[kv[":effect"] + 1] = P.normalize_effect(sec[kv[":effect"] + 1])
    unknown = set(refines) - names
    if unknown:
        raise P.PDDLError(f"oracle_ext refines unknown action(s): {', '.join(sorted(unknown))}")
    # write out
    lines = [f"; ORACLE domain: shared/everyday_domain.pddl + task-specific refinements (generated, do not edit)",
             f"(define (domain {dom[1][1]})"]
    for sec in dom[2:]:
        if sec[0] == ":action":
            body = sec[2:]
            lines.append(f"  (:action {sec[1]}")
            for i in range(0, len(body), 2):
                lines.append(f"    {body[i]} {fmt(body[i + 1], 4 + len(body[i]))}")
            lines[-1] += ")"
        elif sec[0] == ":predicates":
            lines.append("  (:predicates")
            lines += ["    " + P.to_str(p) for p in sec[1:]]
            lines[-1] += ")"
        else:
            lines.append("  " + fmt(sec, 2))
    return "\n".join(lines) + ")\n"


def build(d: Path) -> dict:
    shared = SHARED.read_text()
    if (d / "oracle_ext.pddl").exists():
        (d / "oracle_domain.pddl").write_text(merge(shared, (d / "oracle_ext.pddl").read_text()))
        decls = stated_predicates((d / "oracle_ext.pddl").read_text(), (d / "oracle_problem.pddl").read_text())
        (d / "agent_domain.pddl").write_text(with_predicates(derive(shared), decls))
    else:  # older format: hand-written oracle domain with @hidden / ;@agent markers
        src = (d / "oracle_domain.pddl").read_text()
        out = []
        for l in src.splitlines():
            if re.search(r";\s*@hidden\b", l):
                continue
            m = re.match(r"^(\s*);@agent\s?(.*)$", l)
            out.append(m.group(1) + m.group(2) if m else l)
        (d / "agent_domain.pddl").write_text(re.sub(r"(\S+)-oracle\b", r"\1-agent", "\n".join(out)) + "\n")
    (d / "agent_problem.pddl").write_text(derive_problem((d / "oracle_problem.pddl").read_text()))
    texts = {f: (d / f).read_text() for f in W.FILES}
    meta = json.loads((d / "meta.json").read_text())
    meta["validation"] = W.validate(texts, meta)
    (d / "meta.json").write_text(json.dumps(meta, indent=2))
    return meta


def main():
    argv = sys.argv[1:]
    from bench import planner as PL
    if "--ff" in argv:                        # --ff PATH: check the oracle with FF / Metric-FF
        i = argv.index("--ff")
        PL.use_ff(argv[i + 1])
        del argv[i:i + 2]
    else:
        PL.use_ff(PL.FF_BIN)
    print("oracle check planner:", PL.name())
    root = Path(argv[0] if argv else "worlds")
    ids = set(argv[1:])
    bad = 0
    for d in sorted(p for p in root.iterdir() if p.is_dir() and (p / "oracle_problem.pddl").exists()):
        if ids and d.name not in ids:
            continue
        try:
            meta = build(d)
        except P.PDDLError as e:
            print(f"BAD {d.name:>6}  {e}")
            bad += 1
            continue
        v = meta["validation"]
        info = v.get("info", {})
        bad += not v["ok"]
        print(f"{'ok ' if v['ok'] else 'BAD'} {d.name:>6}  solvable={meta.get('solvable')!s:5}  "
              f"planner={info.get('oracle_search')}  plan={len(info.get('oracle_plan') or [])} steps")
        if info.get("oracle_plan"):
            print("       " + " ".join(info["oracle_plan"]))
        for e in v["errors"]:
            print("       error:", e)
        for w in v["warnings"]:
            print("       warning:", w)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
