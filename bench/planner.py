"""Check a domain + problem with a classical planner: FF / Metric-FF, or Fast Downward.

FF / Metric-FF is used when its path is given (run.py --ff PATH, tools/build_worlds.py --ff PATH,
or the environment variable FF_BIN). It runs with -s 0, plain FF search: enforced hill-climbing,
then complete best-first search if that fails, so "no plan" is a proof of unsolvability.
Otherwise Fast Downward is used (LAMA-first): pip install up-fast-downward
"""
from __future__ import annotations

import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path


def fd_path() -> Path | None:
    try:
        import up_fast_downward
    except ImportError:
        return None
    p = Path(up_fast_downward.__file__).parent / "downward" / "fast-downward.py"
    return p if p.exists() else None


FF_BIN = os.environ.get("FF_BIN") or None


def use_ff(path: str | None):
    """Select FF / Metric-FF (path to its ff binary) for every later solve() call."""
    global FF_BIN
    FF_BIN = str(Path(path).expanduser().resolve()) if path else None
    if FF_BIN and not os.access(FF_BIN, os.X_OK):
        raise SystemExit(f"FF binary not found or not executable: {FF_BIN}")


def name() -> str:
    return f"metric-ff -s 0 ({FF_BIN})" if FF_BIN else "fast-downward lama-first (FF heuristic + landmarks)"


def solve(domain_text: str, problem_text: str, timeout: int = 120):
    """Returns (plan, status): status is "found", "unsolvable", "timeout" or "error: ...".
    Plans are lists of "(action args)" strings."""
    if FF_BIN:
        return solve_ff(domain_text, problem_text, timeout)
    fd = fd_path()
    if fd is None:
        return None, "error: Fast Downward not installed (pip install up-fast-downward)"
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        (t / "d.pddl").write_text(domain_text)
        (t / "p.pddl").write_text(problem_text)
        try:
            r = subprocess.run([sys.executable, str(fd), "--alias", "lama-first", "--plan-file", str(t / "plan"),
                                str(t / "d.pddl"), str(t / "p.pddl")],
                               cwd=tmp, capture_output=True, text=True, timeout=timeout)
        except subprocess.TimeoutExpired:
            return None, "timeout"
        if (t / "plan").exists():
            steps = [l.strip() for l in (t / "plan").read_text().splitlines()
                     if l.strip().startswith("(")]
            return steps, "found"
        out = r.stdout + r.stderr
        # exit codes 11/12: search space exhausted / completely explored without a plan
        if r.returncode in (11, 12) or "Search stopped without finding a solution" in out \
                or "Completely explored state space" in out:
            return None, "unsolvable"
        return None, f"error: exit {r.returncode}: {out.strip().splitlines()[-1] if out.strip() else ''}"


def parse_ff_output(out: str):
    """(plan, status) from FF / Metric-FF's printed output."""
    if "found legal plan" in out:
        tail = out.split("found legal plan", 1)[1]
        steps = []
        for line in tail.splitlines():
            m = re.match(r"\s*(?:step)?\s*\d+:\s*(\S.*?)\s*$", line)
            if m:
                steps.append("(" + m.group(1).lower() + ")")
            elif steps and line.strip():
                break
        return steps, "found"
    if ("proven unsolvable" in out or "simplified to FALSE" in out
            or "goal can be simplified to FALSE" in out):
        return None, "unsolvable"
    if "simplified to TRUE" in out:
        return [], "found"
    lines = [l for l in out.strip().splitlines() if l.strip()]
    return None, "error: " + (lines[-1].strip() if lines else "no output")


def pad_empty_types(domain_text: str, problem_text: str) -> str:
    """FF refuses a domain whose predicates use a type with no objects ("declared to use unknown or
    empty type"), e.g. 'goal' in a problem without named goals. Add one inert placeholder object for
    each such type. Nothing in the problem mentions it, so it changes no plan."""
    from . import pddl as P
    d, p = P.parse_domain(domain_text), P.parse_problem(problem_text)
    objs = {**d.constants, **p.objects}
    empty = [t for t in d.types if t != "object"
             and not any(d.is_subtype(ot, t) for ot in objs.values())]
    if not empty:
        return problem_text
    extra = " ".join(f"ff-placeholder-{t} - {t}" for t in empty)
    i = problem_text.lower().index("(:objects") + len("(:objects")
    return problem_text[:i] + " " + extra + problem_text[i:]


def solve_ff(domain_text: str, problem_text: str, timeout: int = 120):
    problem_text = pad_empty_types(domain_text, problem_text)
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        (t / "d.pddl").write_text(domain_text)
        (t / "p.pddl").write_text(problem_text)
        try:
            r = subprocess.run([FF_BIN, "-s", "0", "-o", str(t / "d.pddl"), "-f", str(t / "p.pddl")],
                               cwd=tmp, capture_output=True, text=True, timeout=timeout)
        except subprocess.TimeoutExpired:
            return None, "timeout"
        out = r.stdout + r.stderr
        if r.returncode < 0 or "malloc" in out or "Segmentation" in out:
            return None, f"error: FF crashed ({out.strip().splitlines()[-1] if out.strip() else r.returncode})"
        return parse_ff_output(out)
