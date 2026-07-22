import Foundation

/// Networking for the feedback feature. Mirrors `AuthService`: a protocol the
/// ViewModel depends on, plus a `Live...` implementation that builds its own
/// endpoints and calls the shared ``APIClient``.
protocol FeedbackService: Sendable {
    /// The people the current user can send feedback to.
    func fetchFreaks() async throws -> [Freak]

    /// Submit new feedback for a recipient.
    func submit(_ feedback: NewFeedbackRequest) async throws
}

struct LiveFeedbackService: FeedbackService {
    private let client: APIClient

    init(client: APIClient = .shared) {
        self.client = client
    }

    func fetchFreaks() async throws -> [Freak] {
        // TODO (students): call the real endpoint, e.g.
        //   try await client.send(Endpoint(path: "/users", method: .get))
        let response: FreakResponse = try await client.send(Endpoint (path: "/users", method: .get))
        
        return response.items
    }

    func submit(_ feedback: NewFeedbackRequest) async throws {
        // TODO (students): POST the feedback, e.g.
        //let endpoint = try Endpoint.json("/feedback", method: .post, body: feedback)
        //try await client.sendExpectingNoContent(endpoint)
    }
}
