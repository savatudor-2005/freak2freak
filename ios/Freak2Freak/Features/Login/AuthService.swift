import Foundation

protocol AuthService: Sendable {
    func login(email: String, password: String) async throws -> User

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
        
        await tokenStore.save(response.token)
        return response.user
    }

    func logout() async {
        try? await client.sendExpectingNoContent(
            Endpoint(path: "/auth/logout", method: .post)
        )
        await tokenStore.clear()
    }
}
