import Foundation

/// Auth endpoints as factories on ``Endpoint`` (call sites read `Endpoint.login`).
/// Mirror this one-extension-per-feature pattern for `feedback`, `users`, etc.
extension Endpoint {
    /// `POST /auth/login` — the only public endpoint (`requiresAuth: false`).
    static func login(body: Data) -> Endpoint {
        Endpoint(path: "/auth/login", method: .post, body: body, requiresAuth: false)
    }

    /// `POST /auth/logout` — revokes the current token server-side (`204`).
    /// `requiresAuth` defaults to `true`, so the bearer token is attached.
    static var logout: Endpoint {
        Endpoint(path: "/auth/logout", method: .post)
    }

    // MARK: Students — declare more endpoints here following the same shape,
    // e.g. `feedback(direction:)`, `users(search:)`, `me`, …
}
