"""The only place the LLM is called (port of LLMManager).

Each Function is one narrow, structured question; its prompt is a template file in prompts/ with {slot} placeholders.
Answers are expected to contain one JSON value, which call_json extracts and parses.

Each call sends the background (the general notes on the task) as the system message and the filled template, with the
PDDL domain and problem, as the user message. The scenario is never given in natural language. Nothing else from earlier calls is sent, to save tokens. The one exception is a
retry: when the feedback slot is not empty and thread names an earlier answer, that answer is put in front of the
feedback, so the LLM sees what it is correcting.

Every prompt is made to fit the model's context window (context_tokens, input and output together, less answer_tokens
kept free for the answer). Slots given as compact.Entries are shortened, the long ones first; the domain,
the current state, the goal and the instructions never are. What was shortened is in the event log.

Reasoning models (e.g. Qwen3) may put their thinking in the answer: everything up to the last </think> is cut.
"""
from __future__ import annotations

import hashlib
import json
import re
import uuid
from enum import Enum
from pathlib import Path

from .compact import Entries, clip, count

PROMPTS = Path(__file__).parent / "prompts"
SLOT = re.compile(r"\{([a-z_]+)\}")        # a {slot} placeholder (JSON examples such as {"tool": ...} do not match)


class Function(Enum):
    DRAFT_PLAN = "draft_plan.txt"                      # Planning
    MAKE_TOOL_CALLS = "make_tool_calls.txt"
    DESIGN_TEST = "design_test.txt"                    # Effect Validation
    CHOOSE_TOOLS = "choose_tools.txt"
    TOOL_INPUT = "tool_input.txt"
    ASK_OBJECT = "ask_object.txt"
    DESCRIBE_OBJECTS = "describe_objects.txt"          # Creative Reasoning (once per problem)
    DIAGNOSE_FAILURE = "diagnose_failure.txt"          # Failure Diagnosis
    LEARN_FROM_MISMATCH = "learn_from_mismatch.txt"    # Observational Learning
    VERIFY_GOAL = "verify_goal.txt"                    # Goal Verification


TOO_LONG = re.compile(r"context.{0,20}(length|window|size)|maximum context|too long|too many tokens|"
                      r"reduce the length|exceed\w* .{0,40}(token|context)", re.I)
OVERHEAD = 40            # tokens the chat format adds around the messages
PREVIOUS = 500           # tokens of the previous answer shown on a retry


class NoRoom(Exception):
    """The prompt, shortened as far as it can be, leaves less room for the answer than the call needs."""


class LLMManager:
    def __init__(self, llm, background: str = "", context_tokens: int = 8192, answer_tokens: int = 2000):
        self.llm = llm
        self.background = background
        self.limit = context_tokens - answer_tokens - OVERHEAD - count(background)       # for the filled template
        self.window = context_tokens - OVERHEAD - count(background)          # for the filled template and the answer
        self.scale = 1.0                    # real tokens per counted token, corrected from what the LLM reports
        self.sizes: dict[str, int] = {}     # function -> its longest prompt so far, in (estimated) tokens
        self.shortened: dict[str, int] = {}
        self.templates: dict[Function, str] = {}
        self.answers: dict[str, str] = {}
        self.calls: dict[str, int] = {}
        self.events: list | None = None     # if set, every answer is appended to it (the event log)
        self.used: dict[str, dict] = {}     # function -> the prompt file it was filled from, its hash, how often
        self.unfilled: dict[str, list] = {} # function -> placeholders that no slot filled (should stay empty)

    def template(self, f: Function) -> str:
        if f not in self.templates:
            path = PROMPTS / f.value
            text = path.read_text()
            self.templates[f] = text
            self.used[f.name] = {"file": f"prompts/{f.value}",
                                 "sha256": hashlib.sha256(text.encode()).hexdigest()[:12], "calls": 0}
        return self.templates[f]

    @staticmethod
    def fill(template: str, slots: dict) -> str:
        out = template
        for k, v in slots.items():
            out = out.replace("{" + k + "}", "" if v is None else str(v))
        return out

    def call(self, f: Function, slots: dict, thread: str | None = None, min_answer: int = 0) -> tuple[str, str]:
        """(answer text, thread id). min_answer: raises NoRoom, without asking, if the prompt cannot be made short
        enough to leave that many tokens for the answer (an answer cut off for lack of room is worse than none)."""
        slots = dict(slots)
        prev = self.answers.get(thread) if thread else None
        if slots.get("feedback"):
            before = "Your previous answer was:\n" + clip(prev, PREVIOUS, True) if prev is not None else ""
            slots["feedback"] = Entries([before, slots["feedback"]], sep="\n\n", middle=True, drop=False)
        template = self.template(f)
        prompt = self.fit(f, template, slots, self.limit)
        if min_answer and self.window - self.size(prompt) < min_answer:
            if self.events is not None:
                self.events.append(f"[NO ROOM FOR ANSWER] {f.name}: the prompt is about {self.size(prompt)} tokens, "
                                   f"{max(0, self.window - self.size(prompt))} would be left for the answer")
            raise NoRoom(f"about {self.size(prompt)} tokens")
        missing = sorted(set(SLOT.findall(template)) - set(slots))
        if missing:                       # a placeholder the code does not fill would reach the LLM as "{name}"
            self.unfilled[f.name] = missing
            if self.events is not None:
                self.events.append(f"[PROMPT WARNING] {f.value}: no value for {', '.join('{' + m + '}' for m in missing)}")
        self.used[f.name]["calls"] += 1
        self.calls[f.name] = self.calls.get(f.name, 0) + 1
        limit = self.limit
        for attempt in range(4):
            before = (getattr(self.llm, "calls", None), getattr(self.llm, "prompt_tokens", None))
            messages = [{"role": "system", "content": self.background}] if self.background else []
            messages.append({"role": "user", "content": prompt})
            try:
                text = self.llm.chat(messages) or ""
                break
            except Exception as e:
                if attempt == 3 or not TOO_LONG.search(str(e)):
                    raise
                limit = int(min(limit, self.size(prompt)) * 0.8)        # the model counts more than we do: shorter
                if self.events is not None:
                    self.events.append(f"[PROMPT TOO LONG] {f.name}: asked again with at most {limit} tokens")
                prompt = self.fit(f, template, slots, limit)
        self._calibrate(before, count(self.background) + count(prompt))
        self.sizes[f.name] = max(self.sizes.get(f.name, 0), self.size(prompt) + count(self.background))
        end = text.rfind("</think>")
        if end >= 0:
            text = text[end + len("</think>"):]
        text = re.sub(r"(?s)<think>.*", "", text).strip()   # cut off mid-thought: no answer
        tid = str(uuid.uuid4())
        self.answers[tid] = text
        if self.events is not None:
            u = self.used[f.name]
            self.events.append(f"[LLM {f.name}] ({u['file']} @{u['sha256']}) {text}")
        return text, tid

    def size(self, text: str) -> int:
        return int(count(text) * self.scale)

    def fit(self, f: Function, template: str, slots: dict, limit: int) -> str:
        """The filled template in at most limit tokens. If it is longer, the slots that may be shortened share the room
        that the rest leaves: short ones stay whole, the long ones get equal parts."""
        full = self.fill(template, slots)
        if self.size(full) <= limit:
            return full
        flexible = {k: v for k, v in slots.items() if isinstance(v, Entries) and "{" + k + "}" in template}
        room = limit - self.size(self.fill(template, {**slots, **{k: "" for k in flexible}}))
        prompt, cut = full, {}
        for _ in range(4):
            left, cut = max(room, 0), {}
            for i, (n, k) in enumerate(sorted((self.size(str(v)), k) for k, v in flexible.items())):
                share = max(30, left // (len(flexible) - i))
                if n > share:
                    cut[k] = flexible[k].cut(int(share / self.scale))
                left -= min(n, share)
            prompt = self.fill(template, {**slots, **cut})
            over = self.size(prompt) - limit
            if over <= 0 or not cut:
                break
            room -= over + 5                    # the cut entries came out a little longer than their share
        self.shortened[f.name] = self.shortened.get(f.name, 0) + 1
        if self.events is not None:
            self.events.append(f"[PROMPT SHORTENED] {f.name}: about {self.size(prompt)} of {limit} tokens; " + (", ".join(
                f"{k} {self.size(str(slots[k]))} -> {self.size(str(v))}" for k, v in cut.items()) or "nothing to shorten"))
        return prompt

    def _calibrate(self, before, counted: int):
        """Corrects the count with the number of prompt tokens the LLM reported for this call, if it did (it only
        ever makes prompts shorter)."""
        calls, tokens = before
        if calls is None or tokens is None or self.llm.calls != calls + 1:
            return
        real = self.llm.prompt_tokens - tokens
        if real > 0:
            self.scale = min(2.0, max(self.scale, real / counted))

    def call_json(self, f: Function, slots: dict, thread: str | None = None, min_answer: int = 0):
        """(parsed JSON or None, raw text, thread id)."""
        text, tid = self.call(f, slots, thread, min_answer)
        return extract_json(text), text, tid


def extract_json(text: str):
    """The outermost JSON object or array in text (tolerates prose and code fences); None if there is none."""
    if not text:
        return None
    start = next((i for i, c in enumerate(text) if c in "{["), -1)
    if start < 0:
        return None
    close = "}" if text[start] == "{" else "]"
    end = text.rfind(close)
    if end > start:
        try:
            return json.loads(text[start:end + 1])
        except json.JSONDecodeError:
            pass
    objs = _objects(text, start + (text[start] == "["))       # {...} {...} or {...},{...}, or an array cut off
    if not objs:
        return None
    return objs if len(objs) > 1 or text[start] == "[" else objs[0]


def _objects(text: str, i: int) -> list:
    """The JSON objects that follow one another from text[i] (separated by blanks or commas), up to the first that is
    not complete."""
    dec, out = json.JSONDecoder(), []
    while True:
        while i < len(text) and text[i] in " \t\r\n,":
            i += 1
        if i >= len(text) or text[i] != "{":
            return out
        try:
            obj, i = dec.raw_decode(text, i)
        except json.JSONDecodeError:
            return out
        out.append(obj)
