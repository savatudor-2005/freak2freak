import Foundation

@Observable
@MainActor
final class HomeViewModel {
    private(set) var greeting: String?
    private(set) var isLoading = false
    private(set) var error: Error?

    private let repository: HomeRepository

    init(repository: HomeRepository? = nil) {
        self.repository = repository ?? LiveHomeRepository()
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let model = try await repository.fetchGreeting()
            greeting = model.message
        } catch {
            self.error = error
        }
    }
}
