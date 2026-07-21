import Foundation

/// State + logic for the profile screen. Depends only on the ``ProfileService``
/// abstraction.
///
/// TODO (students): call `load()` from `ProfileView` (e.g. in `.task { }`) and
/// render `profile` instead of the hardcoded sample data.
@Observable
@MainActor
final class ProfileViewModel {
    private(set) var profile: Profile?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let service: ProfileService

    init(service: ProfileService = LiveProfileService()) {
        self.service = service
    }

    func load() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            profile = try await service.fetchProfile()
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
