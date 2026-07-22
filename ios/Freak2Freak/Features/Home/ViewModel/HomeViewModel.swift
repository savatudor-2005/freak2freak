import Foundation

@Observable
@MainActor
final class HomeViewModel {
    private(set) var feedback: [Feedback] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    var user: User?
    
    private let service: HomeService
    private let profileService: ProfileService
    
    var received: [Feedback] { feedback.filter { $0.direction == .received } }
    var given: [Feedback] { feedback.filter { $0.direction == .given } }

    init(service: HomeService = LiveHomeService(),
         profileService: ProfileService = LiveProfileService()
    ) {
        self.service = service
        self.profileService = profileService
    }

    func load() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            feedback = try await service.fetchAllFeedback()
            
            let profile = try await profileService.fetchProfile()
            self.user = profile.user
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
