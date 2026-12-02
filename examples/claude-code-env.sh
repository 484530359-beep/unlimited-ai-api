#!/usr/bin/env bash
# Use Unlimited AI API from Claude Code.
# Usage: export UNLIMITED_API_KEY="sk-res-..."
#        source claude-code-env.sh
#        claude
#
# Claude Code talks to the Anthropic protocol; point it at the
# endpoint below and it will use glm-5.3 / deepseek-v4.1-flash
# through /v1/messages.

export ANTHROPIC_BASE_URL="https://reseller.neonode.cloud"
export ANTHROPIC_AUTH_TOKEN="${UNLIMITED_API_KEY:-sk-res-YOUR_KEY_HERE}"

echo "Claude Code is now pointed at Unlimited AI API (${ANTHROPIC_BASE_URL})."
