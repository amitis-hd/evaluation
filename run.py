#!/usr/bin/env python3
"""Benchmark planning frameworks on PDDL worlds generated from an Excel sheet of prompts.

  python run.py prompts.xlsx --framework frameworks/doremi.py --framework frameworks/reflect.py
  python run.py prompts.xlsx --generate-only            # only build/cache the worlds
  python run.py --worlds examples/worlds --framework frameworks/classical_planner.py
"""
from __future__ import annotations

import argparse
import csv
import importlib.util
import json
import os
import sys
import time
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))

from bench import worldgen as W            # noqa: E402
from bench.harness import Episode           # noqa: E402
from bench.llm import LLM                   # noqa: E402

PROMPT_COLS = ["prompt", "problem", "question", "scenario", "text", "task"]
ID_COLS = ["id", "problem_id", "pid", "index"]
HINT_WORDS = ["solution", "answer", "solvable", "label", "gold"]


# --------------------------------------------------------------------------- input

def read_sheet(path, sheet, id_col, prompt_col, hint_cols):
    import pandas as pd
    df = pd.read_excel(path, sheet_name=sheet if sheet is not None else 0, dtype=str).fillna("")
    lower = {c.lower().strip(): c for c in df.columns}

    def pick(given, candidates, what):
        if given:
            if given not in df.columns:
                sys.exit(f"column '{given}' not found; columns are {list(df.columns)}")
            return given
        for c in candidates:
            if c in lower:
                return lower[c]
        return None

    pcol = pick(prompt_col, PROMPT_COLS, "prompt")
    if pcol is None:
        pcol = df.columns[0]
        print(f"note: no prompt column recognised, using the first column '{pcol}' (set --prompt-col)")
    icol = pick(id_col, ID_COLS, "id")
    hcols = hint_cols.split(",") if hint_cols else [c for c in df.columns
                                                   if c not in (pcol, icol) and any(w in c.lower() for w in HINT_WORDS)]
    rows = []
    for i, r in df.iterrows():
        prompt = str(r[pcol]).strip()
        if not prompt:
            continue
        pid = W.sanitize_id(r[icol]) if icol and str(r[icol]).strip() else f"row{i + 2}"
        rows.append((pid, prompt, {c: r[c] for c in hcols}))
    print(f"read {len(rows)} prompts from {path} (prompt column '{pcol}', id column '{icol or 'row number'}'"
          + (f", hints from {hcols}" if hcols else "") + ")")
    return rows


def load_framework(path: str):
    p = Path(path).resolve()
    spec = importlib.util.spec_from_file_location(f"fw_{p.stem}_{abs(hash(p)) % 10**6}", p)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    if not hasattr(mod, "Framework"):
        sys.exit(f"{path} must define a class called Framework")
    cls = mod.Framework
    name = getattr(cls, "name", None) or p.stem
    if name == "framework":
        name = p.stem
    return name, cls


# --------------------------------------------------------------------------- report

def _mean(xs):
    xs = [x for x in xs if x is not None]
    return round(sum(xs) / len(xs), 2) if xs else None


def summarise(results: list[dict]) -> list[dict]:
    out = []
    for fw in sorted({r["framework"] for r in results}):
        all_rs = [r for r in results if r["framework"] == fw]
        rs = [r for r in all_rs if r["end_reason"] != "infrastructure_error"]
        if not rs:                      # nothing scorable: every episode failed on the LLM service / set-up
            out.append({"framework": fw, "problems": 0, "not_scored_infrastructure_errors": len(all_rs)})
            continue
        sol = [r for r in rs if r["solvable"]]
        uns = [r for r in rs if not r["solvable"]]
        succ = [r for r in sol if r["goal_reached"]]
        fails = Counter()
        for r in rs:
            fails.update(r["step_fail_kinds"])
        row = {
            "framework": fw, "problems": len(rs),
            "not_scored_infrastructure_errors": len(all_rs) - len(rs),
            "feedback": rs[0].get("feedback_detail", "generic"),
            "correct_%": round(100 * sum(r["correct"] for r in rs) / len(rs), 1),
            "solvable": len(sol),
            "solved_%": round(100 * len(succ) / len(sol), 1) if sol else None,
            "unsolvable": len(uns),
            "unsolvable_detected_%": round(100 * sum(r["correct"] for r in uns) / len(uns), 1) if uns else None,
            "solved_first_try": sum(1 for r in succ if r["steps_failed"] == 0),
            "solved_after_recovery": sum(1 for r in succ if r["steps_failed"] > 0),
            "avg_framework_calls": _mean([r["framework_calls"] for r in rs]),
            "avg_steps": _mean([r["steps_executed"] for r in rs]),
            "avg_failed_steps": _mean([r["steps_failed"] for r in rs]),
            "avg_syntax_errors": _mean([r["step_fail_kinds"].get("syntax_error", 0) for r in rs]),
            "avg_syntax_repairs": _mean([r["framework_stats"].get("syntax_repairs", 0) for r in rs]),
            "avg_replans": _mean([r["replans"] for r in rs]),
            "avg_observations": _mean([sum(r["observations"].values()) for r in rs]),
            "avg_plan_len_vs_shortest": _mean([r["plan_length"] / r["shortest_plan_length"]
                                               for r in succ if r["shortest_plan_length"]]),
            "quality_%": round(100 * sum(r["quality_passed"] for r in succ) / max(1, sum(r["quality_total"] for r in succ)), 1)
            if succ and any(r["quality_total"] for r in succ) else None,
            "avg_llm_calls": _mean([r["framework_stats"].get("llm_calls", 0) + r["framework_stats"].get("llm_cache_hits", 0) for r in rs]),
            "avg_tokens": _mean([r["framework_stats"].get("prompt_tokens", 0) + r["framework_stats"].get("completion_tokens", 0) for r in rs]),
            "end_reasons": dict(Counter(r["end_reason"] for r in rs)),
            "step_failures": dict(fails),
        }
        out.append(row)
    return out


def print_table(summary):
    if not summary:
        return
    keys = []
    for s in sorted(summary, key=len, reverse=True):       # rows may differ (unscored frameworks are short)
        keys += [k for k in s if k not in ("end_reasons", "step_failures") and k not in keys]
    print("\n" + "=" * 70 + "\nRESULTS")
    width = max(len(k) for k in keys) + 2
    print("".join(f"{'':{width}}") + "".join(f"{s['framework']:>20}" for s in summary))
    for k in keys[1:]:
        print(f"{k:{width}}" + "".join(f"{str(s.get(k, '')):>20}" for s in summary))
    for s in summary:
        if "end_reasons" not in s:
            print(f"\n{s['framework']}: not scored, every episode failed on the LLM service or set-up "
                  "(see the error column in episodes.csv)")
            continue
        print(f"\n{s['framework']}: end reasons {s['end_reasons']}")
        print(f"{' ' * len(s['framework'])}  step failures {s['step_failures'] or '{}'}")


def write_reports(out: Path, results, summary):
    out.mkdir(parents=True, exist_ok=True)
    (out / "traces").mkdir(exist_ok=True)
    for r in results:
        (out / "traces" / f"{r['framework']}__{r['problem_id']}.json").write_text(json.dumps(r, indent=1, default=str))
        events = (r.get("framework_stats") or {}).get("events")
        if events:
            (out / "traces" / f"{r['framework']}__{r['problem_id']}.log.txt").write_text("\n\n".join(map(str, events)))
    flat = []
    for r in results:
        f = {k: v for k, v in r.items() if k not in ("trace", "final_state", "quality", "error")}
        for k in ("step_fail_kinds", "observations", "framework_stats"):
            for kk, vv in (r[k] or {}).items():
                f[f"{k}.{kk}"] = vv
            f.pop(k, None)
        f["executed_plan"] = " ".join(r["executed_plan"])
        f["error"] = (r["error"] or "").splitlines()[0] if r["error"] else ""
        flat.append(f)
    cols = sorted({k for f in flat for k in f}, key=lambda k: (list(flat[0]).index(k) if k in flat[0] else 999, k))
    with open(out / "episodes.csv", "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=cols)
        w.writeheader()
        w.writerows(flat)
    with open(out / "summary.csv", "w", newline="") as fh:
        fields = []
        for s_ in summary:
            fields += [k for k in s_ if k not in fields]
        w = csv.DictWriter(fh, fieldnames=fields)
        w.writeheader()
        for s in summary:
            w.writerow({k: json.dumps(v) if isinstance(v, dict) else v for k, v in s.items()})
    (out / "summary.json").write_text(json.dumps(summary, indent=2))


# --------------------------------------------------------------------------- main

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("excel", nargs="?", help="Excel file with one prompt per row")
    ap.add_argument("--sheet", help="sheet name (default: first sheet)")
    ap.add_argument("--prompt-col", help="column with the problem text (default: auto-detect)")
    ap.add_argument("--id-col", help="column with a problem id (default: auto-detect, else row number)")
    ap.add_argument("--hint-cols", help="comma-separated columns passed to the world generator as reference "
                                        "(default: columns whose name contains solution/answer/solvable/label/gold)")
    ap.add_argument("--worlds", default="worlds", help="folder where generated worlds are cached (default: worlds)")
    ap.add_argument("--framework", action="append", default=[], help="path to a framework .py file (repeatable)")
    ap.add_argument("--gen-model", default=os.environ.get("OPENAI_MODEL", "gpt-5.4-mini"), help="model for world generation")
    ap.add_argument("--framework-model", default=os.environ.get("OPENAI_MODEL", "gpt-5.4-mini"), help="model given to frameworks")
    ap.add_argument("--no-framework-cache", action="store_true", help="do not cache framework LLM calls")
    ap.add_argument("--regenerate", action="store_true", help="regenerate worlds even if cached (overwrites them)")
    ap.add_argument("--generate-only", action="store_true", help="build and validate worlds, run nothing")
    ap.add_argument("--limit", type=int, help="only the first N problems")
    ap.add_argument("--ids", help="comma-separated problem ids to run")
    ap.add_argument("--max-steps", type=int, default=30)
    ap.add_argument("--max-calls", type=int, default=60)
    ap.add_argument("--failure-detail", choices=["masked", "full", "none"], default="masked",
                    help="for frameworks with feedback_detail = \"detailed\": how much a failed step reveals "
                         "(default: masked = hidden causes are not named). Generic frameworks only hear \"failed\".")
    ap.add_argument("--no-action-inspection", action="store_true", help="refuse Observe('action:NAME') queries")
    ap.add_argument("--out", help="results folder (default: results/<timestamp>)")
    ap.add_argument("--syntax", choices=["strict", "lenient"], default="strict",
                    help="strict (default): a step must be exactly (action-name arg ...), anything else is a "
                         "failed step; lenient: obvious format slips are repaired, and counted")
    ap.add_argument("--ff", default=os.environ.get("FF_BIN"),
                    help="path to an FF / Metric-FF binary used to check the oracle worlds "
                         "(default: $FF_BIN; without it, Fast Downward is used)")
    args = ap.parse_args()
    from bench import planner as PL
    PL.use_ff(args.ff)
    print("oracle check planner:", PL.name())
    print("step syntax:", args.syntax)

    worlds_root = Path(args.worlds)
    if args.excel:
        rows = read_sheet(args.excel, args.sheet, args.id_col, args.prompt_col, args.hint_cols)
    else:
        rows = []
        if not worlds_root.is_dir():
            sys.exit(f"worlds folder not found: {worlds_root.resolve()}")
        for d in sorted(p for p in worlds_root.iterdir() if p.is_dir()):
            loaded = W.load_world(d)
            if loaded:
                rows.append((d.name, loaded[1].get("prompt", ""), loaded[1].get("hints") or {}))
            else:
                missing = [f for f in W.FILES + ["meta.json"] if not (d / f).exists()]
                print(f"  skipping folder {d}: missing {', '.join(missing)}")
        print(f"using {len(rows)} cached worlds from {worlds_root.resolve()}: {', '.join(r[0] for r in rows)}")
    if args.ids:
        keep = set(args.ids.split(","))
        absent = keep - {r[0] for r in rows}
        if absent:
            print(f"requested id(s) not found: {', '.join(sorted(absent))}")
        rows = [r for r in rows if r[0] in keep]
        if not rows:
            sys.exit("nothing to run")
    if args.limit:
        rows = rows[:args.limit]

    gen_llm = LLM(args.gen_model, cache_dir=ROOT / ".cache" / "llm") if os.environ.get("OPENAI_API_KEY") else None
    worlds, bad = [], []
    for pid, prompt, hints in rows:
        try:
            texts, meta = W.get_world(pid, prompt, hints, worlds_root, gen_llm, regenerate=args.regenerate)
        except Exception as e:
            print(f"  [{pid}] world unavailable: {e}")
            bad.append(pid)
            continue
        v = meta.get("validation", {})
        tag = "ok" if v.get("ok") else "INVALID"
        print(f"  [{pid}] world {tag}: {meta.get('source')}, solvable={meta.get('solvable')}, "
              f"search={v.get('info', {}).get('oracle_search')}"
              + ("" if v.get("ok") else " - " + "; ".join(v.get("errors", [])[:3])))
        (worlds.append((pid, texts, meta)) if v.get("ok") else bad.append(pid))
    if gen_llm:
        print(f"world generation: {gen_llm.calls} LLM calls, {gen_llm.cache_hits} from cache")
    if bad:
        print(f"{len(bad)} world(s) skipped because they are missing or invalid: {', '.join(bad)}"
              f"\n  (fix the files in {worlds_root}/<id>/ by hand, or rerun with --regenerate)")
    if args.generate_only or not args.framework:
        if not args.framework and not args.generate_only:
            print("no --framework given; worlds are built, nothing was run")
        return

    # set-up check: an LLM framework that cannot reach its LLM must stop the run, not be scored as failing
    if any(Path(p).stem not in ("classical_planner", "socket_agent") for p in args.framework):
        try:
            import openai  # noqa: F401
        except ImportError:
            sys.exit(f"the 'openai' package is not installed for this Python ({sys.executable}).\n"
                     f"  install it with:  {sys.executable} -m pip install openai")
        if not os.environ.get("OPENAI_API_KEY"):
            sys.exit("OPENAI_API_KEY is not set. Set it first:  export OPENAI_API_KEY=sk-...")

    fws = [load_framework(p) for p in args.framework]
    results = []
    for name, cls in fws:
        for pid, texts, meta in worlds:
            llm = LLM(args.framework_model, cache_dir=None if args.no_framework_cache else ROOT / ".cache" / "llm")
            fw = cls(llm=llm, config={"syntax": args.syntax})
            fw.name = name
            r = Episode(pid, texts, meta, fw, max_steps=args.max_steps, max_calls=args.max_calls,
                        failure_detail=args.failure_detail,
                        allow_action_inspection=not args.no_action_inspection, syntax=args.syntax).run()
            results.append(r)
            print(f"  {name:>18} | {pid:<20} | {r['end_reason']:<26} | correct={r['correct']!s:<5} | "
                  f"calls={r['framework_calls']} steps={r['steps_executed']} failed={r['steps_failed']}"
                  + (f" | {r['error'].splitlines()[0]}" if r["error"] else ""))
    if not results:
        return
    summary = summarise(results)
    out = Path(args.out) if args.out else ROOT / "results" / time.strftime("%Y%m%d-%H%M%S")
    write_reports(out, results, summary)
    print_table(summary)
    print(f"\nreports written to {out}/ (summary.csv, episodes.csv, traces/)")


if __name__ == "__main__":
    main()
