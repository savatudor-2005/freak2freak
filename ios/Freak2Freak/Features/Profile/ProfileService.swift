import Foundation

/// Networking for the profile screen. Mirrors `AuthService`: a protocol the
/// ViewModel depends on, plus a `Live...` implementation that builds its own
/// endpoints and calls the shared ``APIClient``.
protocol ProfileService: Sendable {
    /// Fetch the current user's profile and feedback counts.
    func fetchProfile() async throws -> Profile
}

struct LiveProfileService: ProfileService {
    private let client: APIClient

    init(client: APIClient = .shared) {
        self.client = client
    }

    func fetchProfile() async throws -> Profile {
        return try await client.send(Endpoint(path: "/users/me", method: .get))
    }
}
