#!/usr/bin/env bash
# List genres with the ScrapeBadger App Store Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/genres.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/list-genres

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/app-store/genres" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
