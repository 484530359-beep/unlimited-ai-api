# Integration notes

Practical behavior of the Unlimited AI API endpoint (`https://reseller.neonode.cloud/v1`), verified against the live service.

## Both models are reasoning models

`glm-5.3` and `deepseek-v4.1-flash` think before they answer. The reasoning is returned separately (`reasoning_content` on the OpenAI protocol, thinking blocks on the Anthropic protocol), but it counts against your `max_tokens` budget.

**What this means for you:** a tiny `max_tokens` (for example 16 or 32) can be consumed entirely by reasoning, leaving an empty visible reply. That is normal behavior for reasoning models, not an error. Use a realistic budget — 800 or more for chat-length answers.

## Reasoning controls

- **OpenAI protocol:** `reasoning_effort` is forwarded to the model.
- **Anthropic protocol:** extended-thinking settings (`thinking.type`) are honored.

## Prompt caching

There is **no implicit prompt caching** on this endpoint: `cached_tokens` in usage responses is always `0`. Long repeated system prompts are billed (in time, on a pass: processed) in full on every request. The gateway does inject a sizable system prompt of its own, so a trivial request can show roughly 2,500 prompt tokens — that is expected and, on a flat pass, costs you nothing extra.

## Protocols

| Protocol | Endpoint | Status |
|---|---|---|
| OpenAI Chat Completions | `/v1/chat/completions` | Supported |
| Anthropic Messages | `/v1/messages` | Supported |
| Gemini | — | Not supported |

Model list: `GET /v1/models` returns exactly `glm-5.3` and `deepseek-v4.1-flash`.

## Limits

Passes carry no rate limit and no concurrency cap. Pass duration is the only limit: 24 hours / 3 days / 7 days / 30 days depending on the pass purchased at https://robotic.neonode.cloud.
