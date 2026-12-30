<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=habitaclia-scraper"><img src="images/banner.png" alt="Habitaclia Scraper API by Piloterr – scrape Habitaclia data as JSON" width="100%"></a>
</p>

# Habitaclia Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Habitaclia Scraper API** lets you extract public data from Habitaclia as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Habitaclia Property API** — Habitaclia property API: price, surface, rooms, year built, features, photos and agency of a home listing in Spain as JSON.
- **Habitaclia Search API** — Search homes for sale on Habitaclia, Spain, by place or results URL: price, surface, rooms, location, photo and link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Habitaclia Property API](#habitaclia-property-api) | `/v2/habitaclia/property` | 100 | Habitaclia property API |
| [Habitaclia Search API](#habitaclia-search-api) | `/v2/habitaclia/search` | 100 | Search homes for sale on Habitaclia, Spain, by place or results URL |

## Table of contents

- [How it works](#how-it-works)
- [Habitaclia Property API](#habitaclia-property-api)
- [Habitaclia Search API](#habitaclia-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Habitaclia Property API

Habitaclia property API: price, surface, rooms, year built, features, photos and agency of a home listing in Spain as JSON.

`GET | POST https://api.piloterr.com/v2/habitaclia/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Habitaclia listing. Example: |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/habitaclia/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HabitacliaProperty = {
  id?: string;
  name?: string;
  url?: string;
  price?: number;
  price_display?: string;
  currency?: string;
  location?: string;
  postal_code?: string;
  surface_m2?: number;
  bedrooms?: number;
  bathrooms?: number;
  year_built?: number;
  property_type?: string;
  transaction?: string;
  description?: string;
  image?: string;
  images?: string[];
  features?: string[];
  seller_name?: string;
  seller_url?: string;
};

const params = new URLSearchParams({
  "query": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d",
});

const response = await fetch(`https://api.piloterr.com/v2/habitaclia/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HabitacliaProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/habitaclia/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
"{\"id\":\"ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1\",\"name\":\"Piso con terraza en venta en Sagrada Família\",\"url\":\"https://www.habitaclia.com/comp…"
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing identifier. |
| `name` | string | Listing title. |
| `url` | string | Listing URL. |
| `price` | number | Price in euros. |
| `price_display` | string | Price formatted with the euro sign. |
| `currency` | string | Currency code, EUR. |
| `location` | string | Neighbourhood or town. |
| `postal_code` | string | Postal code. |
| `surface_m2` | number | Surface in square metres. |
| `bedrooms` | number | Number of rooms. |
| `bathrooms` | number | Number of bathrooms. |
| `year_built` | number | Year of construction. |
| `property_type` | string | Type of home, such as piso or casa. |
| `transaction` | string | sale or rent. |
| `description` | string | Text of the listing. |
| `image` | string | Main photo URL. |
| `images` | string[] | Photo URLs. |
| `features` | string[] | Equipment and features, in Spanish. |
| `seller_name` | string | Name of the seller. |
| `seller_url` | string | Seller page on Habitaclia. |

## Habitaclia Search API

Search homes for sale on Habitaclia, Spain, by place or results URL: price, surface, rooms, location, photo and link.

`GET | POST https://api.piloterr.com/v2/habitaclia/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Place name, or URL of a habitaclia.com results page for homes for sale. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/habitaclia/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "barcelona",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HabitacliaSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    bedrooms?: number;
    currency?: string;
    location?: string;
    bathrooms?: number;
    surface_m2?: number;
    description?: unknown;
    seller_type?: string;
    price_display?: string;
    property_type?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "barcelona",
});

const response = await fetch(`https://api.piloterr.com/v2/habitaclia/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HabitacliaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/habitaclia/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "barcelona"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1",
      "url": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/ec389da5-f48f-4f2a-a4f2-1c7ef375e4f1/d",
      "name": "Piso con terraza en venta en Eixample",
      "image": "https://static.fotocasa.es/images/ads/8cf5f687-e620-4cfd-adf6-74de60ec2ca5?rule=web_370x277_ar",
      "price": 615000,
      "bedrooms": 3,
      "currency": "EUR",
      "location": "Barcelona Capital, Barcelona",
      "bathrooms": 2,
      "surface_m2": 90,
      "description": null,
      "seller_type": "professional",
      "price_display": "615.000 €",
      "property_type": "piso"
    },
    {
      "id": "dc8e7eb8-de47-419a-ba36-44a964185e18",
      "url": "https://www.habitaclia.com/comprar/planta-intermedia/eixample/barcelona-capital/dc8e7eb8-de47-419a-ba36-44a964185e18/d",
      "name": "Bajo con ascensor en venta en Eixample",
      "image": "https://static.fotocasa.es/images/ads/2a38d7d1-9913-4ebd-bf5e-cc67548ace11?rule=web_370x277_ar",
      "price": 495000,
      "bedrooms": 2,
      "currency": "EUR",
      "location": "Barcelona Capital, Barcelona",
      "bathrooms": 3,
      "surface_m2": 95,
      "description": null,
      "seller_type": "professional",
      "price_display": "495.000 €",
      "property_type": "bajo"
    }
  ],
  "pagination": {
    "next": "https://www.habitaclia.com/comprar/viviendas/barcelona-provincia/barcelona-capital/s/2",
    "page": 1,
    "per_page": 32,
    "total_pages": 480,
    "total_results": 15358
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price, price_display, currency, location, surface_m2, bedrooms, bathrooms, image, property_type, seller_type, description. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].bathrooms` | integer |  |
| `results[].surface_m2` | integer |  |
| `results[].description` | null |  |
| `results[].seller_type` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next page URL. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Habitaclia plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Habitaclia?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/habitaclia/property` **100**, `/v2/habitaclia/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper) for plans.

### What data does the Habitaclia API return?

Each endpoint returns structured JSON: **Habitaclia Property** — `id`, `name`, `url`, `price`, `price_display`, `currency`; **Habitaclia Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=habitaclia-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=habitaclia-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=habitaclia-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Habitaclia is a trademark of its respective owner. This repository is not affiliated with or endorsed by Habitaclia. Examples are released under the MIT license.</sub>
