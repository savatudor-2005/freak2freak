import Foundation

/// State + logic for the home feed. Depends only on the ``HomeService``
/// abstraction and exposes the received/given split the View renders.
///
/// TODO (students): call `load()` from `HomeView` (e.g. in `.task { }`) and
/// render `received` / `given` instead of the hardcoded sample data.
@Observable
@MainActor
final class HomeViewModel {
    private(set) var feedback: [Feedback] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let service: HomeService

    init(service: HomeService = LiveHomeService()) {
        self.service = service
    }

    var received: [Feedback] { feedback.filter { $0.direction == .received } }
    var given: [Feedback] { feedback.filter { $0.direction == .given } }

    func load() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            feedback = try await service.fetchFeedback()
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
