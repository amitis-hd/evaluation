"""OpenAI chat client with an on-disk cache.

Identical requests (same model, messages and options) are answered from the cache,
so re-running the benchmark does not repeat paid calls. Set OPENAI_API_KEY.
"""
from __future__ import annotations

import hashlib
import json
import os
import time
from pathlib import Path


class LLM:
    def __init__(self, model: str | None = None, cache_dir: str | Path | None = ".cache/llm",
                 temperature: float | None = None, max_retries: int = 4):
        self.model = model or os.environ.get("OPENAI_MODEL", "gpt-4o")
        self.cache_dir = Path(cache_dir) if cache_dir else None
        self.temperature = temperature
        self.max_retries = max_retries
        self.calls = 0            # requests actually sent
        self.cache_hits = 0
        self.prompt_tokens = 0
        self.completion_tokens = 0
        self._client = None

    def _client_(self):
        if self._client is None:
            from openai import OpenAI
            self._client = OpenAI()
        return self._client

    def chat(self, messages: list[dict], json_mode: bool = False) -> str:
        req = {"model": self.model, "messages": messages}
        if self.temperature is not None:
            req["temperature"] = self.temperature
        if json_mode:
            req["response_format"] = {"type": "json_object"}

        path = None
        if self.cache_dir:
            key = hashlib.sha256(json.dumps(req, sort_keys=True).encode()).hexdigest()
            path = self.cache_dir / f"{key}.json"
            if path.exists():
                self.cache_hits += 1
                return json.loads(path.read_text())["content"]

        for attempt in range(self.max_retries):
            try:
                resp = self._client_().chat.completions.create(**req)
                break
            except Exception:                       # rate limits, timeouts
                if attempt == self.max_retries - 1:
                    raise
                time.sleep(2 ** attempt)
        self.calls += 1
        content = resp.choices[0].message.content or ""
        if resp.usage:
            self.prompt_tokens += resp.usage.prompt_tokens or 0
            self.completion_tokens += resp.usage.completion_tokens or 0
        if path:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps({"request": req, "content": content}, indent=1))
        return content

    def stats(self) -> dict:
        return {"llm_calls": self.calls, "llm_cache_hits": self.cache_hits,
                "prompt_tokens": self.prompt_tokens, "completion_tokens": self.completion_tokens}
