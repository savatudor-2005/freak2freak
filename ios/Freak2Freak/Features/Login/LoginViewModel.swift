import Foundation

@Observable
@MainActor
final class LoginViewModel {
    var email = "" {
        didSet { clearErrorOnEdit() }
    }
    var password = "" {
        didSet { clearErrorOnEdit() }
    }

    private(set) var isLoading = false
    private(set) var errorMessage: String?
    private(set) var didAuthenticate = false

    private let service: AuthService

    init(service: AuthService = LiveAuthService()) {
        self.service = service
    }

    var canSubmit: Bool {
        !email.isEmpty && !password.isEmpty && !isLoading
    }

    private func clearErrorOnEdit() {
        if errorMessage != nil {
            errorMessage = nil
        }
    }

    func reset() {
        email = ""
        password = ""
        errorMessage = nil
        didAuthenticate = false
    }

    func logIn() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await service.login(
                email: email.trimmingCharacters(in: .whitespacesAndNewlines),
                password: password
            )
            didAuthenticate = true
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
