"""Get app details with the ScrapeBadger App Store Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/app.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/get-app
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

app_id = "570060128"

response = requests.get(
    f"https://scrapebadger.com/v1/app-store/apps/{app_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "country": "us",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
