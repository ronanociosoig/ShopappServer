import Vapor

// MARK: - Storage key

private struct OrderStoreKey: StorageKey {
    typealias Value = OrderStore
}

extension Application {
    var orderStore: OrderStore {
        get {
            guard let store = storage[OrderStoreKey.self] else {
                fatalError("OrderStore not configured. Call app.orderStore = OrderStore() in configure.")
            }
            return store
        }
        set { storage[OrderStoreKey.self] = newValue }
    }
}

// MARK: - OrderStore actor

actor OrderStore {
    private var orders: [PastOrder]

    init() {
        self.orders = SeedData.pastOrders
    }

    func all() -> [PastOrder] { orders }

    func status(for id: UUID) -> OrderStatus {
        guard let order = orders.first(where: { $0.id == id }) else {
            return .processing
        }
        let days = Date().timeIntervalSince(order.placedAt) / 86_400
        switch days {
        case ..<2:  return .processing
        case 2..<5: return .shipped
        default:    return .delivered
        }
    }

    func insert(_ order: PastOrder) {
        orders.insert(order, at: 0)
    }
}
