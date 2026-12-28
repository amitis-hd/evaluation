#!/usr/bin/env python3
"""Find the smallest part of a domain that makes FF / Metric-FF crash.

Starts from the full oracle domain (which crashes) and keeps removing pieces for as long
as FF still crashes: first whole actions, then single effect parts and precondition parts
of the actions that are left. What remains is the construct that triggers the crash.
Needs only Python 3; nothing is installed.

  python3 ff_bisect.py PATH/TO/ff PATH/TO/world_folder

Writes the smallest crashing domain to ff_crash_min.pddl in the current folder.
"""
import copy
import re
import subprocess
import sys
import tempfile
from pathlib import Path


# ------------------------------------------------------------------ s-expressions
def parse(text):
    text = re.sub(r";[^\n]*", "", text)
    toks = re.findall(r"\(|\)|[^\s()]+", text)
    pos = 0

    def rd():
        nonlocal pos
        t = toks[pos]
        pos += 1
        if t != "(":
            return t
        out = []
        while toks[pos] != ")":
            out.append(rd())
        pos += 1
        return out
    return rd()


def show(e, ind=0):
    if not isinstance(e, list):
        return e
    flat = "(" + " ".join(show(x) for x in e) + ")"
    if len(flat) + ind < 100:
        return flat
    pad = " " * (ind + 2)
    return "(" + show(e[0]) + "".join("\n" + pad + show(x, ind + 2) for x in e[1:]) + ")"


def is_action(s):
    return isinstance(s, list) and s[:1] == [":action"]


# ------------------------------------------------------------------ running FF
calls = 0


def crashes(ff, dom, problem, tmp):
    global calls
    calls += 1
    d = Path(tmp) / "d.pddl"
    d.write_text(show(dom) + "\n")
    try:
        r = subprocess.run([ff, "-s", "0", "-o", str(d), "-f", str(problem)],
                           capture_output=True, text=True, timeout=60)
    except subprocess.TimeoutExpired:
        return False
    out = r.stdout + r.stderr
    return r.returncode < 0 or r.returncode in (134, 139) or "malloc" in out or "Segmentation" in out


# ------------------------------------------------------------------ pieces of the domain
def action_items(dom):
    """(action index, field index, item index) for every top-level part of every action's
    precondition and effect."""
    items = []
    for ai, sec in enumerate(dom):
        if is_action(sec):
            for k in range(2, len(sec) - 1, 2):
                if sec[k] in (":precondition", ":effect"):
                    v = sec[k + 1]
                    if isinstance(v, list) and v[:1] == ["and"]:
                        items += [(ai, k + 1, j) for j in range(1, len(v))]
    return items


def without_actions(dom, drop):
    return [s for i, s in enumerate(dom) if i not in drop]


def without_items(dom, drop):
    new = copy.deepcopy(dom)
    by_field = {}
    for ai, f, j in drop:
        by_field.setdefault((ai, f), set()).add(j)
    for (ai, f), js in by_field.items():
        new[ai][f] = [x for j, x in enumerate(new[ai][f]) if j not in js]
    return new


def ddmin(pieces, still_crashes):
    """Delta debugging: shrink `pieces` while still_crashes(kept pieces) holds."""
    n = 2
    while len(pieces) >= 2:
        size = max(1, len(pieces) // n)
        chunks = [pieces[i:i + size] for i in range(0, len(pieces), size)]
        for c in chunks:
            rest = [p for p in pieces if p not in c]
            if still_crashes(rest):
                pieces, n = rest, max(n - 1, 2)
                print(f"  still crashes with {len(pieces)} left")
                break
        else:
            if n >= len(pieces):
                break
            n = min(len(pieces), n * 2)
    return pieces


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    ff, world = sys.argv[1], Path(sys.argv[2])
    dom_text = (world / "oracle_domain.pddl").read_text()
    dom = parse(dom_text)
    problem_text = (world / "oracle_problem.pddl").read_text()
    try:   # send FF exactly what the benchmark sends it: placeholders for empty types included
        sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
        from bench.planner import pad_empty_types
        problem_text = pad_empty_types(dom_text, problem_text)
    except ImportError:
        pass
    with tempfile.TemporaryDirectory() as tmp:
        problem = Path(tmp) / "p.pddl"
        problem.write_text(problem_text)
        if not crashes(ff, dom, problem, tmp):
            sys.exit("the full oracle domain does not crash FF; nothing to look for")
        print("full oracle domain crashes FF")

        acts = [i for i, s in enumerate(dom) if is_action(s)]
        print(f"\nstep 1: removing whole actions ({len(acts)} to start)")
        keep = ddmin(acts, lambda kept: crashes(
            ff, without_actions(dom, set(acts) - set(kept)), problem, tmp))
        dom = without_actions(dom, set(acts) - set(keep))
        print("actions needed for the crash:", ", ".join(s[1] for s in dom if is_action(s)))

        items = action_items(dom)
        print(f"\nstep 2: removing parts of those actions ({len(items)} to start)")
        keep = ddmin(items, lambda kept: crashes(
            ff, without_items(dom, set(items) - set(kept)), problem, tmp))
        dom = without_items(dom, set(items) - set(keep))

    Path("ff_crash_min.pddl").write_text(show(dom) + "\n")
    print(f"\nFF was run {calls} times. Smallest crashing actions:\n")
    for s in dom:
        if is_action(s):
            print(show(s, 2), "\n")
    print("(whole domain written to ff_crash_min.pddl)")


if __name__ == "__main__":
    main()
