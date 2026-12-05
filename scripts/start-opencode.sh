#!/bin/sh
set -eu

: "${LLM_BASE_URL:?LLM_BASE_URL required}"
: "${LLM_MODEL_ID:?LLM_MODEL_ID required}"
test -r /run/secrets/llm_api_key
OPENCODE_PASSWORD=$(cat /run/secrets/web_password)
: "${OPENCODE_PASSWORD:?web password required}"
export OPENCODE_PASSWORD
exec opencode serve --hostname 0.0.0.0 --port 4096
