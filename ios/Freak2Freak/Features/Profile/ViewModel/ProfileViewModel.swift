import Foundation

@Observable
@MainActor
final class ProfileViewModel: LoadableViewModel {
    private(set) var profile: Profile?
    var isLoading = false
    var errorMessage: String?

    private let service: ProfileService

    init(service: ProfileService = LiveProfileService()) {
        self.service = service
    }

    func load() async {
        await perform {
            profile = try await service.fetchProfile()
        }
    }
}
