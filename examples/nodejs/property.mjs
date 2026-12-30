// Habitaclia Property API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node property.mjs

const params = new URLSearchParams({
  "query": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d",
});

const response = await fetch(`https://api.piloterr.com/v2/habitaclia/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
