# Unlimited AI API — GLM-5.3 · DeepSeek V4.1 Flash

Access passes for a self-hosted open-model API. One key, two frontier open models, no rate limit and no concurrency cap — you pay for time, not tokens.

- **Store:** https://robotic.neonode.cloud
- **API endpoint:** `https://reseller.neonode.cloud/v1`
- **Support:** Telegram [@LimitlessLLMAPI](https://t.me/LimitlessLLMAPI)

## Models

| Model ID | Notes |
|---|---|
| `glm-5.3` | Reasoning model |
| `deepseek-v4.1-flash` | Reasoning model |

Use the exact model IDs above in your API calls.

## Pricing

| Pass | Duration | Price |
|---|---|---|
| Day Pass | 24 hours | $0.99 |
| 3-Day Pass | 3 days | $2.49 |
| 7-Day Pass | 7 days | $4.99 |
| 30-Day Pass | 30 days | $12.49 |

Every pass includes both models, with no rate limit and no concurrency cap for the duration of the pass. Passes are delivered instantly in the on-site checkout after payment (USDT).

## Protocols

- **OpenAI-compatible** — Chat Completions at `/v1/chat/completions`, model list at `/v1/models`
- **Anthropic-compatible** — Messages at `/v1/messages` (works with Claude Code and other Anthropic-SDK clients)
- Gemini protocol is **not** supported.

## Quickstart

### OpenAI protocol (Python)

```python
from openai import OpenAI

client = OpenAI(
    base_url="https://reseller.neonode.cloud/v1",
    api_key="sk-res-YOUR_KEY_HERE",
)

resp = client.chat.completions.create(
    model="glm-5.3",
    messages=[{"role": "user", "content": "Hello!"}],
    max_tokens=800,
)
print(resp.choices[0].message.content)
```

See [`examples/openai-python.py`](examples/openai-python.py) for a runnable version covering both models.

### Anthropic protocol (curl)

```bash
curl https://reseller.neonode.cloud/v1/messages \
  -H "x-api-key: sk-res-YOUR_KEY_HERE" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{
    "model": "deepseek-v4.1-flash",
    "max_tokens": 800,
    "messages": [{"role": "user", "content": "Hello!"}]
  }'
```

See [`examples/anthropic-curl.sh`](examples/anthropic-curl.sh), and [`examples/claude-code-env.sh`](examples/claude-code-env.sh) for using the endpoint from Claude Code.

## Client guides

Step-by-step setup guides for popular clients:

- [SillyTavern](https://robotic.neonode.cloud/sillytavern-api-key/)
- [Cline](https://robotic.neonode.cloud/cline-api/)
- [Claude Code](https://robotic.neonode.cloud/claude-code-api/)
- [Cherry Studio](https://robotic.neonode.cloud/cherry-studio-api/)
- [Janitor AI](https://robotic.neonode.cloud/janitor-ai-api/)
- [OpenCode](https://robotic.neonode.cloud/opencode-api/)
- [RisuAI](https://robotic.neonode.cloud/risuai-api/)

More background reading: [GLM-5.3 API](https://robotic.neonode.cloud/glm-5-3-api/) · [Unlimited DeepSeek API](https://robotic.neonode.cloud/deepseek-unlimited-api/) · [DeepSeek API pricing](https://robotic.neonode.cloud/deepseek-api-pricing/) · [API cost calculator](https://robotic.neonode.cloud/api-cost-calculator/)

Before integrating, read [`docs/integration-notes.md`](docs/integration-notes.md) — it covers reasoning-model token behavior, reasoning controls on both protocols, and prompt caching.

## Benchmark

Measured on the production upstream on 2026-12-02: 100 streaming runs per model, `max_tokens` 800, concurrency 4.

| Model | TTFT P50 | Output speed P50 | Runs completed |
|---|---|---|---|
| `glm-5.3` | 1.02 s | 140.3 tok/s | 98 / 100 |
| `deepseek-v4.1-flash` | 0.94 s | 139.1 tok/s | 99 / 100 |

Full method and raw data: https://robotic.neonode.cloud/api-benchmark/

## Notes

- This is an independent service. It is not affiliated with Zhipu AI, DeepSeek, OpenAI, or Anthropic.
- Legal: [Terms](https://robotic.neonode.cloud/terms/) · [Privacy](https://robotic.neonode.cloud/privacy/) · [Refund policy](https://robotic.neonode.cloud/refund-policy/) · [Acceptable use](https://robotic.neonode.cloud/acceptable-use/)
