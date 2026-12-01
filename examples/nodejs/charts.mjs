// Get top charts with the ScrapeBadger App Store Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/charts.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/app-store/charts

const params = new URLSearchParams({
  country: 'us',
  type: 'top-free',
  limit: '25',
});

const response = await fetch(`https://scrapebadger.com/v1/app-store/charts?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
