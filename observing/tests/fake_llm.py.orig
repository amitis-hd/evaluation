"""A scripted stand-in for the LLM, for testing the framework without a model.

Answers by which prompt it is given (recognised by the first words of its template file). Override any answer with
FakeLLM(answers={"DRAFT_PLAN": "...", ...}); a list of answers is used in turn, then its last one repeats.
"""
import json
from pathlib import Path

from observing.llm_manager import Function

PROMPTS = Path(__file__).parent.parent / "prompts"
MARKERS = {f.name: (PROMPTS / f.value).read_text().split("{", 1)[0].split("\n", 1)[0][:60] for f in Function}

DEFAULT = {
    "DRAFT_PLAN": "IDEA: walk.\nPLAN:\n1. Walk.\n   EXPECT: I have walked.",
    "MAKE_TOOL_CALLS": json.dumps([{"tool": "act", "args": {"step": 1, "action": "walk", "objects": [],
                                                            "expect": {"(walked)": True}}}]),
    "DESIGN_TEST": "SUCCESS",
    "CHOOSE_TOOLS": json.dumps({"decision": "RETHINK", "core": "the last step", "failed_step_role": "core",
                                "explanation": "the step did not work as the model says", "tools": ["lesson"]}),
    "TOOL_INPUT": json.dumps({"text": "that action did not work here", "about": []}),
    "ASK_OBJECT": "no, nothing special is seen",
    "DESCRIBE_OBJECTS": "**Objects:**\nAFFORDANCES-TEXT\n**Locations:**\nas listed.",
    "DIAGNOSE_FAILURE": "Reason 1: unknown. Workaround subplan: none.",
    "LEARN_FROM_MISMATCH": "The world differs from what was expected.",
    "VERIFY_GOAL": "The goal is not achieved.",
}


class FakeLLM:
    def __init__(self, answers=None):
        self.answers = {**DEFAULT, **(answers or {})}
        self.used = {}
        self.prompts = []
        self.calls = 0
        self.cache_hits = 0

    def chat(self, messages, json_mode=False):
        text = messages[-1]["content"]
        kind = next((k for k, m in MARKERS.items() if text.startswith(m)), "UNKNOWN")
        self.prompts.append((kind, text))
        self.calls += 1
        a = self.answers.get(kind, "")
        if isinstance(a, list):
            n = self.used.get(kind, 0)
            self.used[kind] = n + 1
            a = a[min(n, len(a) - 1)]
        return a(text) if callable(a) else a

    def stats(self):
        return {"llm_calls": self.calls}
