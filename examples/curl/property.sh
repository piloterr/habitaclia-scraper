#!/usr/bin/env bash
# Habitaclia Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/habitaclia/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.habitaclia.com/comprar-piso-fantastica_vivienda_en_sagrada_familia_sagrada_familia-barcelona-i4190004382401.htm
