<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=olxbg-scraper"><img src="images/banner.png" alt="OLX.bg Scraper API by Piloterr – scrape OLX.bg data as JSON" width="100%"></a>
</p>

# OLX.bg Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr OLX.bg Scraper API** lets you extract public data from OLX.bg as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **OLX.bg Ad API** — Read one OLX.bg real estate ad as JSON: price, location, area, description, photos, characteristics and seller type.
- **OLX.bg Search API** — OLX.bg search API: ads in Bulgaria for a keyword or listing URL, with price, location, date, property type, area and photo.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [OLX.bg Ad API](#olxbg-ad-api) | `/v2/olxbg/ad` | 100 | Read one OLX.bg real estate ad as JSON |
| [OLX.bg Search API](#olxbg-search-api) | `/v2/olxbg/search` | 100 | OLX.bg search API |

## Table of contents

- [How it works](#how-it-works)
- [OLX.bg Ad API](#olxbg-ad-api)
- [OLX.bg Search API](#olxbg-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## OLX.bg Ad API

Read one OLX.bg real estate ad as JSON: price, location, area, description, photos, characteristics and seller type.

`GET | POST https://api.piloterr.com/v2/olxbg/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one OLX.bg ad, containing /d/ad/ and ending in the ad code and .html. A search URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/olxbg/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.olx.bg/d/ad/dvustaen-apartament-v-gr-varna-kaysieva-gradina-CID368-IDa86sV.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OlxBgAd = {
  id?: string;
  url?: string;
  city?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  area_m2?: number;
  currency?: string;
  district?: string;
  latitude?: number;
  location?: string;
  longitude?: number;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  negotiable?: boolean;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  refreshed_at?: string;
  price_display?: string;
  property_type?: string;
};

const params = new URLSearchParams({
  "query": "https://www.olx.bg/d/ad/dvustaen-apartament-v-gr-varna-kaysieva-gradina-CID368-IDa86sV.html",
});

const response = await fetch(`https://api.piloterr.com/v2/olxbg/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OlxBgAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/olxbg/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.olx.bg/d/ad/dvustaen-apartament-v-gr-varna-kaysieva-gradina-CID368-IDa86sV.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "149694842",
  "url": "https://www.olx.bg/d/ad/dvustaen-apartament-v-gr-varna-kaysieva-gradina-CID368-IDa86sV.html",
  "city": "гр. Варна",
  "name": "Двустаен апартамент в гр.Варна, Кайсиева градина!",
  "image": "https://frankfurt.apollo.olxcdn.com:443/v1/files/sgjvc9wiihb8-BG/image",
  "price": 360,
  "images": [
    "https://frankfurt.apollo.olxcdn.com:443/v1/files/sgjvc9wiihb8-BG/image",
    "https://frankfurt.apollo.olxcdn.com:443/v1/files/qgl6u2r5uch7-BG/image"
  ],
  "area_m2": 50,
  "currency": "EUR",
  "district": "Кайсиева градина",
  "latitude": 43.23863,
  "location": "Област Варна, гр. Варна, Кайсиева градина",
  "longitude": 27.86128,
  "posted_at": "2026-11-05",
  "attributes": [
    {
      "name": "Цена на кв.м",
      "value": "7.20"
    },
    {
      "name": "Тип апартамент",
      "value": "2 - стаен"
    }
  ],
  "negotiable": false,
  "description": "Референтен номер: 2165967\n\nРеволюшън Естейт представя двустаен апартамент в гр.Варна, Кайсиева градина!",
  "seller_name": "example",
  "seller_type": "business",
  "refreshed_at": "2026-12-20",
  "price_display": "360 €",
  "property_type": "2 - стаен"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric ad identifier. |
| `url` | string | URL of the ad. |
| `city` | string | City name. |
| `name` | string | Ad title. |
| `image` | string | URL of the first photo. |
| `price` | integer | Price as a number, null when the ad gives none. |
| `images` | string[] | URLs of all photos. |
| `area_m2` | integer | Area in square metres, null when the ad has none. |
| `currency` | string | Currency code of the price. |
| `district` | string | District name, when given. |
| `latitude` | number | Latitude of the ad map point, which can be approximate. |
| `location` | string | Region, city and district. |
| `longitude` | number | Longitude of the ad map point, which can be approximate. |
| `posted_at` | string | Date the ad was created, YYYY-MM-DD. |
| `attributes[]` | object[] | Characteristics of the ad, each with name and value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `negotiable` | boolean | Whether the price is marked as negotiable. |
| `description` | string | Text written by the seller. |
| `seller_name` | string | Contact or account name shown on the ad. It can be the name of a private person. |
| `seller_type` | string | business or private. |
| `refreshed_at` | string | Date of the last refresh, YYYY-MM-DD. |
| `price_display` | string | Price as OLX.bg writes it. |
| `property_type` | string | Apartment type, null when the ad has none. |

## OLX.bg Search API

OLX.bg search API: ads in Bulgaria for a keyword or listing URL, with price, location, date, property type, area and photo.

`GET | POST https://api.piloterr.com/v2/olxbg/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, searched in real estate, or an OLX.bg listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/olxbg/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "varna",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OlxBgSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    area_m2?: number;
    currency?: string;
    location?: string;
    posted_at?: string;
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
  "query": "varna",
});

const response = await fetch(`https://api.piloterr.com/v2/olxbg/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OlxBgSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/olxbg/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "varna"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "149931943",
      "url": "https://www.olx.bg/d/ad/dava-se-pod-naem-mezonet-pod-naem-v-bazar-levski-5196011-CID368-IDa9699.html",
      "name": "Дава се под наем мезонет под наем в Базар Левски 5196011",
      "image": "https://frankfurt.apollo.olxcdn.com:443/v1/files/tcdw0emxewzn3-BG/image",
      "price": 180,
      "area_m2": 20,
      "currency": "EUR",
      "location": "Област Варна, гр. Варна, Базар Левски",
      "posted_at": "2026-11-26",
      "price_display": "180 €",
      "property_type": "мезонет"
    },
    {
      "id": "149698977",
      "url": "https://www.olx.bg/d/ad/ednostaen-apartament-pod-naem-lyatno-kino-trakiya-varna-CID368-IDa87xD.html",
      "name": "Едностаен апартамент под наем – Лятно кино Тракия, Варна",
      "image": "https://frankfurt.apollo.olxcdn.com:443/v1/files/r4rfg1ol7be32-BG/image",
      "price": 250,
      "area_m2": 30,
      "currency": "EUR",
      "location": "Област Варна, гр. Варна, Лятно кино Тракия",
      "posted_at": "2026-11-05",
      "price_display": "250 €",
      "property_type": "1 - стаен"
    }
  ],
  "pagination": {
    "next": "https://www.olx.bg/nedvizhimi-imoti/q-varna/?page=2",
    "page": 1,
    "per_page": 40,
    "total_pages": 25,
    "total_results": 1000
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, location, posted_at, image, property_type and area_m2. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].area_m2` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — OLX.bg plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape OLX.bg?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/olxbg/ad` **100**, `/v2/olxbg/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper) for plans.

### What data does the OLX.bg API return?

Each endpoint returns structured JSON: **OLX.bg Ad** — `id`, `url`, `city`, `name`, `image`, `price`; **OLX.bg Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=olxbg-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=olxbg-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=olxbg-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>OLX.bg is a trademark of its respective owner. This repository is not affiliated with or endorsed by OLX.bg. Examples are released under the MIT license.</sub>
