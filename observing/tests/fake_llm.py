"""A scripted stand-in for the LLM, for testing the framework without a model.

Answers by which prompt it is given (recognised by the template's first words). Override any answer with
FakeLLM(answers={"DRAFT_PLAN": "...", ...}); a list of answers is used in turn, then its last one repeats.
"""
import json

MARKERS = {
    "DRAFT_PLAN": "You are an AI planner for an autonomous robot agent",
    "MAKE_TOOL_CALLS": "Turn a robot's plan into function calls",
    "DESIGN_TEST": "You are a meticulous and logical AI planner",
    "CHOOSE_TOOLS": "Something did not go as the robot expected",
    "TOOL_INPUT": "Write the input for one recovery tool",
    "ASK_OBJECT": "A robot looks closely at",
    "DESCRIBE_OBJECTS": "You are a strict reasoning engine",
    "DIAGNOSE_FAILURE": "You are a diagnostic expert",
    "LEARN_FROM_MISMATCH": "You are analyzing whether an action worked",
    "VERIFY_GOAL": "You were given a goal",
}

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
