import Foundation

/// Stores the bearer token issued at login and read on every authed request.
/// ``APIClient`` depends on this abstraction so the storage strategy is
/// swappable: ``KeychainTokenStore`` is the wired default (persists across
/// launches); ``InMemoryTokenStore`` below is a non-persistent alternative for
/// tests and previews.
protocol TokenStore: Sendable {
    var token: String? { get async }
    func save(_ token: String) async
    func clear() async
}

/// In-memory token store; the token is lost when the app terminates.
actor InMemoryTokenStore: TokenStore {
    static let shared = InMemoryTokenStore()

    private(set) var token: String?

    func save(_ token: String) { self.token = token }
    func clear() { token = nil }
}
