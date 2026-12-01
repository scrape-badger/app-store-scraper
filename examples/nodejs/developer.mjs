// Get a developer's apps with the ScrapeBadger App Store Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/developer.mjs  (Node.js 18+)

const artistId = '570060151';
const params = new URLSearchParams({
  country: 'us',
});

const response = await fetch(`https://scrapebadger.com/v1/app-store/developers/${encodeURIComponent(artistId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
