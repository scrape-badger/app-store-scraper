#!/usr/bin/env bash
# Get top charts with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/charts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/charts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/charts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=us' \
  --data-urlencode 'type=top-free' \
  --data-urlencode 'limit=25'
