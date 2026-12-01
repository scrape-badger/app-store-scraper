#!/usr/bin/env bash
# Get a developer's apps with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/developer.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/developers/570060151" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=us'
