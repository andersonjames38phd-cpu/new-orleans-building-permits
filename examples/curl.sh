#!/usr/bin/env bash
# New Orleans Building Permits - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~new-orleans-building-permits"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Roofing permits in the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 7,
    "permitTypes": [
      "roofing"
    ],
    "maxResults": 500
  }'

# 2. Commercial projects worth $100,000 or more (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "landUse": "commercial",
    "minConstructionValue": 100000,
    "maxResults": 200
  }'

# 3. French Quarter permits with a contractor (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "neighborhoods": [
      "french quarter"
    ],
    "onlyWithContractor": true,
    "issuedWithinDays": 60,
    "maxResults": 200
  }'
