"""Get app reviews with the ScrapeBadger App Store Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/reviews.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/get-reviews
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

app_id = "324684580"

response = requests.get(
    f"https://scrapebadger.com/v1/app-store/apps/{app_id}/reviews",
    headers={"X-API-Key": API_KEY},
    params={
        "country": "us",
        "sort": "mostRecent",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
