import Foundation

/// State + logic for the login screen. Depends only on the ``AuthRepository``
/// abstraction, and stays navigation-free — it exposes `didAuthenticate` and
/// the `View` decides where to go next.
@Observable
@MainActor
final class LoginViewModel {
    // Inputs bound to the text fields.
    var email = ""
    var password = ""

    // Outputs the View observes.
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    private(set) var didAuthenticate = false

    private let repository: AuthRepository

    init(repository: AuthRepository = DefaultAuthRepository()) {
        self.repository = repository
    }

    /// Whether the login button should be enabled.
    var canSubmit: Bool {
        !email.isEmpty && !password.isEmpty && !isLoading
    }

    /// Attempt to log in. On success sets `didAuthenticate`; on failure sets a
    /// user-facing `errorMessage`.
    func logIn() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await repository.login(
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
