import Vapor

public func configure(_ app: Application) throws {
    // Match iOS app's default JSONDecoder (deferredToDate = seconds since 2001-01-01).
    // This is the Foundation default for both JSONEncoder and JSONDecoder.
    var encoder = JSONEncoder()
    encoder.dateEncodingStrategy = .deferredToDate
    ContentConfiguration.global.use(encoder: encoder, for: .json)

    var decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .deferredToDate
    ContentConfiguration.global.use(decoder: decoder, for: .json)

    app.orderStore = OrderStore()
    try routes(app)
}
