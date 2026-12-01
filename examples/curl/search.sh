#!/usr/bin/env bash
# Search apps with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=language learning' \
  --data-urlencode 'country=us' \
  --data-urlencode 'limit=10'
