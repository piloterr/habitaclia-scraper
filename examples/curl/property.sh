#!/usr/bin/env bash
# Habitaclia Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/habitaclia/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d
