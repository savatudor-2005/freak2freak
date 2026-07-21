import Foundation

/// Networking for the home feed. Mirrors `AuthService`: define a protocol the
/// ViewModel depends on, plus a `Live...` implementation that builds its own
/// endpoints and calls the shared ``APIClient``.
protocol HomeService: Sendable {
    /// Fetch the current user's feedback (both received and given).
    func fetchFeedback() async throws -> [Feedback]
}

struct LiveHomeService: HomeService {
    private let client: APIClient

    init(client: APIClient = .shared) {
        self.client = client
    }

    func fetchFeedback() async throws -> [Feedback] {
        // TODO (students): call the real endpoint, e.g.
        //   try await client.send(Endpoint(path: "/feedback", method: .get))
        // Returning an empty list for now so the app builds and the feed is empty.
        []
    }
}
