import Foundation

protocol HomeRepository: Sendable {
    func fetchGreeting() async throws -> GreetingModel
}

struct LiveHomeRepository: HomeRepository {
    let service: NetworkService

    init(service: NetworkService = .shared) {
        self.service = service
    }

    func fetchGreeting() async throws -> GreetingModel {
        try await service.fetchGreeting()
    }
}
