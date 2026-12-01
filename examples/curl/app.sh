#!/usr/bin/env bash
# Get app details with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/app.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/get-app

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/apps/570060128" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=us'
