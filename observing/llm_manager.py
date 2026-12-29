"""The only place the LLM is called (port of LLMManager).

Each Function is one narrow, structured question; its prompt is a template file in prompts/ with {slot} placeholders.
Answers are expected to contain one JSON value, which call_json extracts and parses.

Each call sends the background (the general notes on the task) as the system message and the filled template, with the
PDDL domain and problem, as the user message. The scenario is never given in natural language. Nothing else from earlier calls is sent, to save tokens. The one exception is a
retry: when the feedback slot is not empty and thread names an earlier answer, that answer is put in front of the
feedback, so the LLM sees what it is correcting.

Reasoning models (e.g. Qwen3) may put their thinking in the answer: everything up to the last </think> is cut.
"""
from __future__ import annotations

import hashlib
import json
import re
import uuid
from enum import Enum
from pathlib import Path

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


class LLMManager:
    def __init__(self, llm, background: str = ""):
        self.llm = llm
        self.background = background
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

    def call(self, f: Function, slots: dict, thread: str | None = None) -> tuple[str, str]:
        """(answer text, thread id)."""
        slots = dict(slots)
        prev = self.answers.get(thread) if thread else None
        if prev is not None and slots.get("feedback"):
            slots["feedback"] = "Your previous answer was:\n" + prev + "\n\n" + slots["feedback"]
        template = self.template(f)
        prompt = self.fill(template, slots)
        missing = sorted(set(SLOT.findall(template)) - set(slots))
        if missing:                       # a placeholder the code does not fill would reach the LLM as "{name}"
            self.unfilled[f.name] = missing
            if self.events is not None:
                self.events.append(f"[PROMPT WARNING] {f.value}: no value for {', '.join('{' + m + '}' for m in missing)}")
        self.used[f.name]["calls"] += 1
        messages = []
        if self.background:
            messages.append({"role": "system", "content": self.background})
        messages.append({"role": "user", "content": prompt})
        self.calls[f.name] = self.calls.get(f.name, 0) + 1
        text = self.llm.chat(messages) or ""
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

    def call_json(self, f: Function, slots: dict, thread: str | None = None):
        """(parsed JSON or None, raw text, thread id)."""
        text, tid = self.call(f, slots, thread)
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
    if end <= start:
        return None
    try:
        return json.loads(text[start:end + 1])
    except json.JSONDecodeError:
        return None
