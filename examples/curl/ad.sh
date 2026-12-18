#!/usr/bin/env bash
# OLX.bg Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/olxbg/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.olx.bg/d/ad/dvustaen-apartament-v-gr-varna-kaysieva-gradina-CID368-IDa86sV.html
