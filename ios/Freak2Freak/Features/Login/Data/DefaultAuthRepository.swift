import Foundation

/// Live ``AuthRepository``: encodes input, calls the ``APIClient``, persists the
/// token, and maps the response DTO to a domain ``AuthSession``. It knows about
/// DTOs; the ViewModel above it does not.
struct DefaultAuthRepository: AuthRepository {
    private let client: APIClient
    private let tokenStore: TokenStore
    private let encoder = JSONEncoder()

    init(
        client: APIClient = .shared,
        tokenStore: TokenStore = KeychainTokenStore.shared
    ) {
        self.client = client
        self.tokenStore = tokenStore
    }

    func login(email: String, password: String) async throws -> AuthSession {
        let body = try encoder.encode(LoginRequestDTO(email: email, password: password))

        let dto: LoginResponseDTO = try await client.send(.login(body: body))

        // Persist the token so subsequent authed requests carry it.
        await tokenStore.save(dto.token)

        return dto.toDomain()
    }

    func logout() async {
        // Best-effort revoke (still carries the current token); `try?` so a user
        // can sign out offline. Always clear locally regardless of the result.
        try? await client.sendExpectingNoContent(.logout)
        await tokenStore.clear()
    }
}
