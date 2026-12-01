#!/usr/bin/env bash
# Get app reviews with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/get-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/apps/324684580/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=us' \
  --data-urlencode 'sort=mostRecent'
