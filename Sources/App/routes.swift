import Vapor

func routes(_ app: Application) throws {
    let orderStore = app.orderStore

    // MARK: - Store: GET /v1/products[?category=X]
    app.get("v1", "products") { (req: Request) async throws -> [StoreProduct] in
        if let category = req.query[String.self, at: "category"] {
            return SeedData.storeProducts.filter { $0.category == category }
        }
        return SeedData.storeProducts
    }

    // MARK: - Store: GET /v1/products/:id
    app.get("v1", "products", ":id") { (req: Request) async throws -> StoreProduct in
        guard let idStr = req.parameters.get("id"),
              let id = UUID(uuidString: idStr),
              let product = SeedData.storeProducts.first(where: { $0.id == id }) else {
            throw Abort(.notFound)
        }
        return product
    }

    // MARK: - Search: GET /v1/search[?q=X][?category=X]
    app.get("v1", "search") { (req: Request) async throws -> [SearchProduct] in
        if let category = req.query[String.self, at: "category"] {
            return SeedData.searchProducts.filter { $0.category == category }
        }
        let q = (req.query[String.self, at: "q"] ?? "").lowercased()
        guard !q.isEmpty else { return SeedData.searchProducts }
        return SeedData.searchProducts.filter {
            $0.name.lowercased().contains(q) || $0.description.lowercased().contains(q)
        }
    }

    // MARK: - Account
    app.get("v1", "account", "profile") { (req: Request) async throws -> UserProfile in
        SeedData.userProfile
    }

    app.get("v1", "account", "addresses") { (req: Request) async throws -> [SavedAddress] in
        SeedData.savedAddresses
    }

    app.get("v1", "account", "cards") { (req: Request) async throws -> [SavedCard] in
        SeedData.savedCards
    }

    // MARK: - Orders
    app.get("v1", "orders") { (req: Request) async throws -> [PastOrder] in
        await orderStore.all()
    }

    app.post("v1", "orders") { (req: Request) async throws -> PlacedOrder in
        PlacedOrder(
            id: UUID(),
            items: [
                OrderLineItem(
                    product: CheckoutProduct(
                        id: UUID(uuidString: "00000000-0000-0000-0004-000000000001")!,
                        name: "MacBook Pro 16\"",
                        price: 2499.99,
                        supportsExtendedGuarantee: true
                    ),
                    quantity: 1
                )
            ],
            shippingAddress: SeedData.shippingAddress,
            deliveryOption: .standard,
            total: 2499.99,
            estimatedDelivery: Date(timeIntervalSinceNow: 5 * 24 * 3600)
        )
    }

    app.get("v1", "orders", ":orderID", "status") { (req: Request) async throws -> OrderStatus in
        guard let idStr = req.parameters.get("orderID"),
              let id = UUID(uuidString: idStr) else {
            throw Abort(.badRequest)
        }
        return await orderStore.status(for: id)
    }

    // MARK: - Promotions
    app.get("v1", "promotions") { (req: Request) async throws -> [Promotion] in
        SeedData.promotions
    }

    // MARK: - Suggestions
    app.get("v1", "suggestions") { (req: Request) async throws -> [SuggestedProduct] in
        SeedData.suggestedProducts
    }

    // MARK: - Support
    app.post("v1", "support", "tickets") { (req: Request) async throws -> HTTPStatus in
        .ok
    }
}
