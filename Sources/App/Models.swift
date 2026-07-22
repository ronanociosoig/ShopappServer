import Vapor
import Foundation

// MARK: - Shared

struct ProductColour: Content {
    let name: String
    let hex: String
}

// MARK: - Store

struct StoreProduct: Content {
    let id: UUID
    let name: String
    let description: String
    let price: Decimal
    let imageURL: URL?
    let category: String
    let isAvailable: Bool
    let availableColours: [ProductColour]
    let supportsExtendedGuarantee: Bool
}

// MARK: - Search

struct SearchProduct: Content {
    let id: UUID
    let name: String
    let description: String
    let price: Decimal
    let imageURL: URL?
    let category: String
    let availableColours: [ProductColour]
    let supportsExtendedGuarantee: Bool
}

// MARK: - Suggestions

struct SuggestedProduct: Content {
    let id: UUID
    let name: String
    let description: String
    let price: Decimal
    let category: String
    var availableColours: [ProductColour] = []
    var supportsExtendedGuarantee: Bool = false
}

// MARK: - Account

struct UserProfile: Content {
    let id: UUID
    let email: String
    let displayName: String
    let avatarURL: URL?
}

struct SavedAddress: Content {
    let id: UUID
    let fullName: String
    let line1: String
    let line2: String?
    let city: String
    let state: String
    let postalCode: String
    let country: String
    let isDefault: Bool
}

enum CardBrand: String, Codable {
    case visa       = "Visa"
    case mastercard = "Mastercard"
    case amex       = "Amex"
    case other      = "Card"
}

struct SavedCard: Content {
    let id: UUID
    let token: String
    let lastFour: String
    let brand: CardBrand
    let expiryMonth: Int
    let expiryYear: Int
    let isDefault: Bool
}

// MARK: - Promotions

struct Promotion: Content {
    let id: UUID
    let title: String
    let subtitle: String
    let discountPercent: Int
    let expiresAt: Date?
}

// MARK: - Orders / PastPurchases

enum OrderStatus: String, Content {
    case processing = "Processing"
    case shipped    = "Shipped"
    case delivered  = "Delivered"
    case cancelled  = "Cancelled"
}

struct PastOrderLine: Content {
    let productID: UUID
    let name: String
    let unitPrice: Decimal
    let quantity: Int
    let hasExtendedGuarantee: Bool
}

struct PastOrderAddress: Content {
    let fullName: String
    let line1: String
    let line2: String?
    let city: String
    let state: String
    let postalCode: String
    let country: String
}

struct PastOrder: Content {
    let id: UUID
    let placedAt: Date
    let estimatedDelivery: Date
    let status: OrderStatus
    let lines: [PastOrderLine]
    let deliveryOptionName: String
    let itemsSubtotal: Decimal
    let deliveryCost: Decimal
    let guaranteeCost: Decimal
    let total: Decimal
    let shippingAddress: PastOrderAddress
}

// MARK: - Checkout

enum DeliveryOption: String, Codable {
    case standard = "Standard Delivery"
    case express  = "Express Delivery"
    case collect  = "Collect from Store"
}

struct CheckoutProduct: Content {
    let id: UUID
    let name: String
    let price: Decimal
    let supportsExtendedGuarantee: Bool
}

struct OrderLineItem: Content {
    let product: CheckoutProduct
    let quantity: Int
}

struct ShippingAddress: Content {
    let id: UUID
    let fullName: String
    let line1: String
    let line2: String?
    let city: String
    let state: String
    let postalCode: String
    let country: String
    let isDefault: Bool
}

struct PlacedOrder: Content {
    let id: UUID
    let items: [OrderLineItem]
    let shippingAddress: ShippingAddress
    let deliveryOption: DeliveryOption
    let total: Decimal
    let estimatedDelivery: Date
}
