#!/usr/bin/env python3
"""Unlimited AI API — OpenAI-protocol example.

Install:  pip install openai
Usage:    export UNLIMITED_API_KEY="sk-res-..."
          python3 openai-python.py
"""
import os

from openai import OpenAI

client = OpenAI(
    base_url="https://reseller.neonode.cloud/v1",
    api_key=os.environ.get("UNLIMITED_API_KEY", "sk-res-YOUR_KEY_HERE"),
)

for model in ("glm-5.3", "deepseek-v4.1-flash"):
    resp = client.chat.completions.create(
        model=model,
        messages=[{"role": "user", "content": "Say hello in one short sentence."}],
        # Both models are reasoning models: give the response enough
        # max_tokens, or the reasoning can consume the whole budget.
        max_tokens=800,
    )
    print(f"[{model}] {resp.choices[0].message.content}")
