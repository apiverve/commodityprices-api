# Commodity Prices API - Ruby Gem

Commodity Prices returns the World Bank Pink Sheet's monthly average price for 58 agricultural, fertilizer and base metal commodities: copper, aluminum, nickel, zinc, tin, iron ore, wheat, maize, rice, soybeans, coffee, cocoa, sugar, cotton, palm oil, urea and more. Each price comes with the previous month, the monthly change, the year-over-year change and the 12-month range, with monthly history back to 1960.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_commodityprices'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_commodityprices
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_commodityprices'

# Initialize the client
client = APIVerve::Commodityprices::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  commodity: "copper",
  group: "base_metals",
  unit: "lb",
  month: "2024-06",
  history: 12
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ commodity: "copper", group: "base_metals", unit: "lb", month: "2024-06", history: 12 })
  puts response["data"]
rescue APIVerve::Commodityprices::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Commodityprices::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Commodityprices::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/commodityprices?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/commodityprices?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/commodityprices?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
