import Foundation

/// Networking for the auth feature. Owns its endpoints, calls the shared
/// ``APIClient``, and persists the bearer token. The ``LoginViewModel`` depends
/// on this protocol, so a fake can stand in for tests and previews.
protocol AuthService: Sendable {
    /// Authenticate with email + password; on success the token is persisted.
    func login(email: String, password: String) async throws -> User

    /// End the session. Best-effort: revokes the token server-side, but always
    /// clears it locally (even offline), so it can't fail — hence no `throws`.
    func logout() async
}

struct LiveAuthService: AuthService {
    private let client: APIClient
    private let tokenStore: TokenStore

    init(
        client: APIClient = .shared,
        tokenStore: TokenStore = KeychainTokenStore.shared
    ) {
        self.client = client
        self.tokenStore = tokenStore
    }

    func login(email: String, password: String) async throws -> User {
        let endpoint = try Endpoint.json(
            "/auth/login",
            method: .post,
            body: LoginRequest(email: email, password: password),
            requiresAuth: false
        )
        let response: LoginResponse = try await client.send(endpoint)

        // Persist the token so subsequent authed requests carry it.
        await tokenStore.save(response.token)
        return response.user
    }

    func logout() async {
        // Best-effort revoke (still carries the current token); `try?` so a user
        // can sign out offline. Always clear locally regardless of the result.
        try? await client.sendExpectingNoContent(
            Endpoint(path: "/auth/logout", method: .post)
        )
        await tokenStore.clear()
    }
}
