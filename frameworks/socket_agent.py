"""Bridge framework: the agent runs in another process (any language) and talks to the harness over TCP.

    python run.py --ids 1010,1011 --framework frameworks/socket_agent.py      # waits for the agent
    python tools/socket_agent_client.py                                       # in another terminal

Address: SOCKET_AGENT_HOST (default 127.0.0.1) and SOCKET_AGENT_PORT (default 5555). The harness
listens; the agent connects ONCE and stays connected for the whole run (every problem, every framework
episode in turn).

Protocol: one JSON object per line (UTF-8, "\\n"-terminated), in both directions.

  agent -> harness, first line after connecting:
      {"type": "hello", "name": "my-agent", "feedback_detail": "generic" | "detailed"}
      feedback_detail is the architecture's own choice, exactly as for in-process frameworks.

  harness -> agent, then the agent answers every one of these with ONE response line:
      {"type": "start",    "task": {"problem_id", "prompt", "domain_pddl", "problem_pddl"}}
      {"type": "feedback", "feedback": {kind, problem_pddl, step, success, message, added, deleted,
                                        observations: [{query, answer, value}], remaining_plan,
                                        step_index, calls_left, steps_left}}

  agent -> harness responses (same meaning as bench/protocol.py):
      {"type": "Plan", "steps": ["(pickup cup)", ...]}
      {"type": "Continue"}
      {"type": "Observe", "queries": ["(pred a b)", "lemon", "action:press"]}
      {"type": "Done"}   {"type": "Unsolvable", "reason": "..."}   {"type": "GiveUp", "reason": "..."}
      Any of them may carry "note"; Plan/Continue/Observe/Done also "stats": {...} (reported per episode).

  harness -> agent, no answer expected:
      {"type": "end", "problem_id", "end_reason", "correct"}      after every episode
"""
from __future__ import annotations

import json
import os
import socket
from dataclasses import asdict

from bench.protocol import Continue, Done, FrameworkBase, GiveUp, Observe, Plan, Unsolvable

_conn = None      # one connection for the whole run
_file = None
_hello: dict = {}


def _connect():
    global _conn, _file, _hello
    if _conn is not None:
        return
    host = os.environ.get("SOCKET_AGENT_HOST", "127.0.0.1")
    port = int(os.environ.get("SOCKET_AGENT_PORT", "5555"))
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((host, port))
    srv.listen(1)
    print(f"socket_agent: waiting for the agent on {host}:{port} ...", flush=True)
    _conn, addr = srv.accept()
    srv.close()
    _file = _conn.makefile("rw", encoding="utf-8", newline="\n")
    _hello = _recv()
    if _hello.get("type") != "hello":
        raise ConnectionError(f"expected a hello line first, got {_hello!r}")
    print(f"socket_agent: connected to {_hello.get('name', 'agent')} from {addr[0]}:{addr[1]} "
          f"(feedback_detail={_hello.get('feedback_detail', 'generic')})", flush=True)


def _send(obj):
    _file.write(json.dumps(obj) + "\n")
    _file.flush()


def _recv() -> dict:
    line = _file.readline()
    if not line:
        raise ConnectionError("the agent closed the connection")
    try:
        return json.loads(line)
    except json.JSONDecodeError as e:
        raise ConnectionError(f"the agent sent a line that is not JSON: {line[:200]!r} ({e})")


_TYPES = {"plan": lambda m: Plan(list(m.get("steps") or []), m.get("note", "")),
          "continue": lambda m: Continue(m.get("note", "")),
          "observe": lambda m: Observe(list(m.get("queries") or []), m.get("note", "")),
          "done": lambda m: Done(m.get("note", "")),
          "unsolvable": lambda m: Unsolvable(m.get("reason", "")),
          "giveup": lambda m: GiveUp(m.get("reason", ""))}


class Framework(FrameworkBase):
    name = "socket_agent"

    def __init__(self, llm=None, config=None):
        super().__init__(llm, config)
        _connect()                                      # before the Episode reads feedback_detail
        self.feedback_detail = _hello.get("feedback_detail", "generic")
        if _hello.get("name"):
            self.name = str(_hello["name"])
        self._stats = {}

    def _ask(self, msg):
        _send(msg)
        m = _recv()
        if isinstance(m.get("stats"), dict):
            self._stats = m["stats"]
        make = _TYPES.get(str(m.get("type", "")).lower().replace("_", "").replace(" ", ""))
        return make(m) if make else m                   # unknown -> the harness reports an invalid response

    def start(self, task):
        self.problem_id = task.problem_id
        return self._ask({"type": "start", "task": asdict(task)})

    def on_feedback(self, fb):
        return self._ask({"type": "feedback", "feedback": asdict(fb)})

    def end(self, info):
        _send({"type": "end", "problem_id": getattr(self, "problem_id", None), **info})

    def stats(self):
        return dict(self._stats)
