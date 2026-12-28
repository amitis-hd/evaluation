#!/usr/bin/env python3
"""Run FF / Metric-FF on variants of the smallest crashing domain, to see which feature
triggers the crash and which rewrite avoids it.

  python3 ff_probe.py PATH/TO/ff ff_crash_min.pddl PATH/TO/world_folder

ff_crash_min.pddl is the file ff_bisect.py wrote.
"""
import copy
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ff_bisect import parse, show, is_action  # noqa: E402


def action(dom, name):
    return next(s for s in dom if is_action(s) and s[1] == name)


def field(act, key):
    return act.index(key) + 1


def rename_atoms(e, old, new):
    if isinstance(e, list):
        return [rename_atoms(x, old, new) for x in e]
    return new if e == old else e


def replace_sub(e, old, new):
    """Replace every occurrence of the sub-expression `old` by `new`."""
    if e == old:
        return copy.deepcopy(new)
    if isinstance(e, list):
        return [replace_sub(x, old, new) for x in e]
    return e


# ---------------------------------------------------------------- variants
# each returns (domain, problem text) or raises if the variant does not apply

def v_original(d, p):
    return d, p


def v_type_renamed(d, p):
    """type 'goal' renamed to 'task-goal'"""
    d = rename_atoms(d, "goal", "task-goal")
    p = p.replace("- goal", "- task-goal")
    return d, p


def v_no_exists(d, p):
    """pluck: the exists becomes an action parameter ?w"""
    d = copy.deepcopy(d)
    a = action(d, "pluck")
    a[field(a, ":parameters")] += ["?w", "-", "physobj"]
    a[field(a, ":precondition")] = ["and", ["part-of", "?o", "?w"], ["actor-at", "?w"]]
    return d, p


def v_no_forall(d, p):
    """putOn: the forall over goals becomes an action parameter ?g"""
    d = copy.deepcopy(d)
    a = action(d, "puton")
    a[field(a, ":parameters")] += ["?g", "-", "goal"]
    a[field(a, ":effect")] = ["and", ["when", ["raises-seat-of", "?top", "?bottom", "?g"], ["achieved", "?g"]]]
    return d, p


def v_partof_fact(d, p):
    """problem gets one part-of fact, so the exists can match something"""
    i = p.index("(:init") + len("(:init")
    return d, p[:i] + " (part-of pillow chair)" + p[i:]


def v_arity2(d, p):
    """raises-seat-of with two arguments (?top ?g), no ?bottom"""
    d = copy.deepcopy(d)

    def fix(e):
        if isinstance(e, list):
            if e[:1] == ["raises-seat-of"]:
                return ["raises-seat-of", e[1]] + e[3:] if len(e) == 4 else e
            return [fix(x) for x in e]
        return e
    d = fix(d)
    for s in d:
        if isinstance(s, list) and s[:1] == [":predicates"]:
            for i, x in enumerate(s):
                if isinstance(x, list) and x[:1] == ["raises-seat-of"]:
                    s[i] = ["raises-seat-of", "?top", "-", "physobj", "?g", "-", "goal"]
    import re
    p = re.sub(r"\(raises-seat-of (\S+) \S+ (\S+)\)", r"(raises-seat-of \1 \2)", p)
    return d, p


def v_when_not_static(d, p):
    """putOn: when-condition uses a changing fact, (holding ?top), instead of only the static one"""
    d = copy.deepcopy(d)
    a = action(d, "puton")
    a[field(a, ":effect")] = ["and", ["forall", ["?g", "-", "goal"],
                                      ["when", ["and", ["holding", "?top"], ["raises-seat-of", "?top", "?bottom", "?g"]],
                                       ["achieved", "?g"]]]]
    return d, p


VARIANTS = [v_original, v_type_renamed, v_no_exists, v_no_forall, v_partof_fact, v_arity2, v_when_not_static]


def run(ff, dom, prob, tmp):
    dp, pp = Path(tmp) / "d.pddl", Path(tmp) / "p.pddl"
    dp.write_text(show(dom) + "\n")
    pp.write_text(prob)
    try:
        r = subprocess.run([ff, "-o", str(dp), "-f", str(pp)], capture_output=True, text=True, timeout=60)
    except subprocess.TimeoutExpired:
        return "timeout"
    out = r.stdout + r.stderr
    if r.returncode < 0 or r.returncode in (134, 139) or "malloc" in out or "Segmentation" in out:
        return "CRASH"
    lines = [l.strip() for l in out.splitlines() if l.strip()]
    return "ok   (" + (lines[-1][:70] if lines else "") + ")"


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    ff, dom = sys.argv[1], parse(Path(sys.argv[2]).read_text())
    prob = (Path(sys.argv[3]) / "oracle_problem.pddl").read_text()
    with tempfile.TemporaryDirectory() as tmp:
        for v in VARIANTS:
            try:
                d, p = v(dom, prob)
                res = run(ff, d, p, tmp)
            except Exception as e:                       # variant does not apply
                res = f"skipped ({type(e).__name__})"
            print(f"{v.__name__[2:]:18} {res:60} {(v.__doc__ or 'unchanged').strip()}")


if __name__ == "__main__":
    main()
