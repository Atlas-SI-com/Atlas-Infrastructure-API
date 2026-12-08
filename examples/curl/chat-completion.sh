#!/usr/bin/env bash
set -euo pipefail

: "${ATLAS_API_KEY:?Define ATLAS_API_KEY no ambiente}"

curl --fail-with-body \
  https://api.infra.atlas-si.com/v1/chat/completions \
  -H "Authorization: Bearer ${ATLAS_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "atlas-lfm3-omni-2b",
    "messages": [
      {"role": "user", "content": "Responde apenas: ATLAS_API_OK"}
    ]
  }'
