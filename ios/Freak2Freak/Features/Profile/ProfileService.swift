import Foundation

protocol ProfileService: Sendable {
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
