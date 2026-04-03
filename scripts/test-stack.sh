#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${BASE_URL:-http://127.0.0.1:4000}"
API_KEY="${API_KEY:-change-me}"
MODEL="${MODEL:-local-fast}"

curl -sS "$BASE_URL/v1/chat/completions" \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "$(jq -cn --arg model "$MODEL" '{model:$model,messages:[{role:"user",content:"Reply with exactly: stack is healthy"}]}')" \
  | jq .
