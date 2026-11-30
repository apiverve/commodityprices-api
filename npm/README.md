# Commodity Prices API

Commodity Prices returns the World Bank Pink Sheet's monthly average price for 58 agricultural, fertilizer and base metal commodities: copper, aluminum, nickel, zinc, tin, iron ore, wheat, maize, rice, soybeans, coffee, cocoa, sugar, cotton, palm oil, urea and more. Each price comes with the previous month, the monthly change, the year-over-year change and the 12-month range, with monthly history back to 1960.

[![npm version](https://img.shields.io/npm/v/@apiverve/commodityprices.svg)](https://www.npmjs.com/package/@apiverve/commodityprices)

This is a JavaScript wrapper for the [Commodity Prices API](https://apiverve.com/marketplace/commodityprices?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/commodityprices
```

Using yarn:
```shell
yarn add @apiverve/commodityprices
```

---

## Configuration

Before using the Commodity Prices API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Commodity Prices API documentation is found here: [https://docs.apiverve.com/ref/commodityprices](https://docs.apiverve.com/ref/commodityprices?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const commoditypricesAPI = require('@apiverve/commodityprices');
const api = new commoditypricesAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  commodity: "copper",
  group: "base_metals",
  unit: "lb",
  month: "2024-06",
  history: 12
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  commodity: "copper",
  group: "base_metals",
  unit: "lb",
  month: "2024-06",
  history: 12
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  commodity: "copper",
  group: "base_metals",
  unit: "lb",
  month: "2024-06",
  history: 12
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 1,
    "month": "2026-10",
    "prices": [
      {
        "commodity": "copper",
        "name": "Copper",
        "group": "base_metals",
        "month": "2026-10",
        "price": 14508,
        "currency": "USD",
        "unit": "metric_ton",
        "publishedUnit": "metric_ton",
        "previousMonth": "2026-09",
        "previousPrice": 14474,
        "change": 34,
        "changePercent": 0.23,
        "changeDirection": "up",
        "yearAgoPrice": 10740,
        "yearOverYearPercent": 35.08,
        "high12m": 14508,
        "high12mMonth": "2026-10",
        "low12m": 10812,
        "low12mMonth": "2025-11"
      }
    ]
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
