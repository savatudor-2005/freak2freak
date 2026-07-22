import Foundation

/// State + logic for the home feed. Depends only on the ``HomeService``
/// abstraction and exposes the received/given split the View renders.
@Observable
@MainActor
final class HomeViewModel {
    private(set) var feedback: [Feedback] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let service: HomeService
    
    var received: [Feedback] { feedback.filter { $0.direction == .received } }
    var given: [Feedback] { feedback.filter { $0.direction == .given } }

    init(service: HomeService = LiveHomeService()) {
        self.service = service
    }

    func load() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            feedback = try await service.fetchAllFeedback()
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
