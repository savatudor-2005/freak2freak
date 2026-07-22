import Foundation

/// Networking for the home feed. Mirrors `AuthService`: define a protocol the
/// ViewModel depends on, plus a `Live...` implementation that builds its own
/// endpoints and calls the shared ``APIClient``.
protocol HomeService: Sendable {
    /// Fetch the current user's feedback for a single direction. The service
    /// stamps `direction` on each item so callers don't need to track it.
    func fetchFeedback(direction: Feedback.DirectionType) async throws -> [Feedback]
    func fetchAllFeedback() async throws -> [Feedback]
}

struct LiveHomeService: HomeService {
    private let client: APIClient

    init(client: APIClient = .shared) {
        self.client = client
    }
    
    func fetchAllFeedback() async throws -> [Feedback] {
        async let received = fetchFeedback(direction: .received)
            async let given = fetchFeedback(direction: .given)
            return try await received + given
    }

    func fetchFeedback(direction: Feedback.DirectionType) async throws -> [Feedback] {
        let endpoint = Endpoint(
            path: "/feedback",
            method: .get,
            queryItems: [
                URLQueryItem(name: "direction", value: direction.rawValue),
                URLQueryItem(name: "page", value: "1"),
                URLQueryItem(name: "perPage", value: "20"),
            ]
        )
        let response: HomeFeedResponse = try await client.send(endpoint)
        return response.items.map { dto in
            Feedback(
                id: dto.id,
                author: dto.author,
                recipient: dto.recipient,
                type: dto.type,
                message: dto.message,
                createdAt: dto.createdAt,
                direction: direction
            )
        }
    }
}
