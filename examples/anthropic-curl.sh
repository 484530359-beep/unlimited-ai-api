#!/usr/bin/env bash
# Unlimited AI API — Anthropic-protocol example (/v1/messages).
# Usage: export UNLIMITED_API_KEY="sk-res-..."
#        ./anthropic-curl.sh
set -euo pipefail

API_KEY="${UNLIMITED_API_KEY:-sk-res-YOUR_KEY_HERE}"

curl -s https://reseller.neonode.cloud/v1/messages \
  -H "x-api-key: ${API_KEY}" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{
    "model": "deepseek-v4.1-flash",
    "max_tokens": 800,
    "messages": [{"role": "user", "content": "Say hello in one short sentence."}]
  }'
echo
