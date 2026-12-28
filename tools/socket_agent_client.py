"""Example agent for frameworks/socket_agent.py. Replace decide() with your own agent.

    python tools/socket_agent_client.py [--host 127.0.0.1] [--port 5555] [--detail generic|detailed]

As written it is interactive: it prints what the harness sends and you type the response, e.g.
    plan (pickup kiddie-pool) (moveto garden) (putdown kiddie-pool)
    continue
    observe (has-property hose graspable) | garden | action:putdown
    done      unsolvable <reason>      giveup <reason>
"""
import argparse
import json
import re
import socket


def decide(msg: dict) -> dict:
    """One harness message in, one response out. Put your agent here."""
    if msg["type"] == "start":
        t = msg["task"]
        print(f"\n=== problem {t['problem_id']}\n{t['prompt']}\n\n{t['problem_pddl']}")
    else:
        f = msg["feedback"]
        print(f"\n--- {f['kind']}: {f.get('step') or ''} {f.get('message') or ''}")
        for k in ("added", "deleted"):
            if f.get(k):
                print(f"  {k}: {' '.join(f[k])}")
        for o in f.get("observations") or []:
            print(f"  observed {o['query']}: {o['answer']}")
        print(f"  steps left {f['steps_left']}, calls left {f['calls_left']}, pending {f['remaining_plan']}")
    while True:
        line = input("> ").strip()
        word, _, rest = line.partition(" ")
        word = word.lower()
        if word == "plan":
            return {"type": "Plan", "steps": re.findall(r"\([^()]*\)", rest)}
        if word == "observe":
            return {"type": "Observe", "queries": [q.strip() for q in rest.split("|") if q.strip()]}
        if word in ("continue", "done"):
            return {"type": word.capitalize()}
        if word in ("unsolvable", "giveup"):
            return {"type": "Unsolvable" if word == "unsolvable" else "GiveUp", "reason": rest}
        if word == "state" and msg["type"] == "feedback":
            print(msg["feedback"]["problem_pddl"])
            continue
        print("plan (..) (..) | continue | observe q1 | q2 | done | unsolvable why | giveup why | state")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=5555)
    ap.add_argument("--name", default="interactive")
    ap.add_argument("--detail", choices=["generic", "detailed"], default="generic")
    a = ap.parse_args()
    with socket.create_connection((a.host, a.port)) as s:
        f = s.makefile("rw", encoding="utf-8", newline="\n")
        f.write(json.dumps({"type": "hello", "name": a.name, "feedback_detail": a.detail}) + "\n")
        f.flush()
        for line in f:
            msg = json.loads(line)
            if msg["type"] == "end":
                print(f"\n=== {msg['problem_id']} ended: {msg['end_reason']}, correct={msg['correct']}")
                continue
            f.write(json.dumps(decide(msg)) + "\n")
            f.flush()


if __name__ == "__main__":
    main()
