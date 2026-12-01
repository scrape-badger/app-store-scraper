"""Get top charts with the ScrapeBadger App Store Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/charts.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/charts
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/app-store/charts",
    headers={"X-API-Key": API_KEY},
    params={
        "country": "us",
        "type": "top-free",
        "limit": 25,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
