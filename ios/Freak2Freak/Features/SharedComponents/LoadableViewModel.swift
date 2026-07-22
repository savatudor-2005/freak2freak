import Foundation

@MainActor
protocol LoadableViewModel: AnyObject {
    var isLoading: Bool { get set }
    var errorMessage: String? { get set }
}

@MainActor
extension LoadableViewModel {
    func perform(_ work: () async throws -> Void) async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            try await work()
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
