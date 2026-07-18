import Foundation

/// The authentication use-cases the presentation layer depends on.
/// ``LoginViewModel`` talks to this protocol, not the network — so a fake can
/// stand in for tests and previews.
protocol AuthRepository: Sendable {
    /// Authenticate with email + password; on success the token is persisted.
    func login(email: String, password: String) async throws -> AuthSession

    /// End the session. Best-effort: revokes the token server-side, but always
    /// clears it locally (even offline), so it can't fail — hence no `throws`.
    func logout() async

    // MARK: Students — add more use-cases following the login/logout shape
    // (declare here, implement in `DefaultAuthRepository`, add the `Endpoint`).
}
