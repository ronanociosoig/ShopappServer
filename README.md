# ShopAppServer

A lightweight [Vapor](https://vapor.codes) (Swift) server that provides a mock REST backend for the [ShopApp](https://github.com/ronanociosoig/Shopapp) iOS project. It serves a seeded product catalogue, account data, orders, promotions, and support endpoints so the iOS app can be developed and tested end-to-end without a real backend.

## Requirements

- Swift 5.9+ / Xcode 15+
- macOS 13 (Ventura) or later

## Getting started

Clone and run with the Swift Package Manager:

```bash
git clone <this-repo-url>
cd ShopAppServer
swift run
```

The server starts on `http://127.0.0.1:8080` by default. To bind to all interfaces (useful when testing against a physical device or simulator on the same network):

```bash
swift run App serve --hostname 0.0.0.0 --port 8080
```

You can also open `Package.swift` directly in Xcode and run the `App` scheme.

## Project structure

```
Sources/App/
├── entrypoint.swift   # @main entry point, bootstraps the Vapor Application
├── configure.swift    # App configuration (JSON date coding, route registration)
├── routes.swift       # All HTTP route definitions
├── Models.swift        # Content (Codable) models shared between requests/responses
├── OrderStore.swift    # In-memory, actor-isolated store for placed orders
└── SeedData.swift      # Static seed data: 88-product catalogue, account, orders, promos
```

Data is entirely in-memory — nothing is persisted to disk or a database. Restarting the server resets all state (except the initial seed data, which is always regenerated).

## API overview

All routes are prefixed with `/v1`.

| Method | Path | Description |
| --- | --- | --- |
| `GET` | `/v1/products` | List all products, optionally filtered by `?category=` |
| `GET` | `/v1/products/:id` | Fetch a single product by UUID |
| `GET` | `/v1/search` | Search products by `?q=` (name/description) or `?category=` |
| `GET` | `/v1/account/profile` | Current user's profile |
| `GET` | `/v1/account/addresses` | Saved shipping addresses |
| `GET` | `/v1/account/cards` | Saved payment cards |
| `GET` | `/v1/orders` | List past orders |
| `POST` | `/v1/orders` | Place a (stubbed) order |
| `GET` | `/v1/orders/:orderID/status` | Order status, derived from time elapsed since placement |
| `GET` | `/v1/promotions` | Active promotions |
| `GET` | `/v1/suggestions` | Suggested/recommended products |
| `POST` | `/v1/support/tickets` | Submit a support ticket (stubbed, returns `200 OK`) |

### Product catalogue

`SeedData.swift` defines 88 products across four categories — Electronics, Furniture, Garden, and Kitchen — each with pricing, colour variants, availability, and extended-guarantee eligibility.

### Order status

`OrderStore` derives an order's status from how much time has passed since it was placed, rather than tracking real fulfillment state:

- `< 2 days` → Processing
- `2–5 days` → Shipped
- `> 5 days` → Delivered

### JSON date encoding

The server matches Foundation's default `JSONEncoder`/`JSONDecoder` date strategy (`deferredToDate`, i.e. seconds since 2001-01-01) to stay compatible with the iOS app's default decoding behaviour without any custom date formatting on either side.

## Notes

This server exists purely to support iOS app development and has no persistence layer, authentication, or real payment processing — all data is static or held in memory for the lifetime of the process.
