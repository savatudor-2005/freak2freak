import Foundation
import SwiftUI

/// State + logic for the "Pick a freak" + "New feedback" flow. Depends only on
/// the ``FeedbackService`` abstraction.
///
/// TODO (students): drive `ModalFreakSheet` / `ModalNewFeedback` from this
/// instead of the hardcoded sample data — load `freaks` on appear, bind the
/// selection + inputs below, and call `send()` from the "Send It" button.
@Observable
@MainActor
final class NewFeedbackViewModel {
    // Loaded list + selection for the "Pick a freak" step.
    private(set) var freaks: [Freak] = []
    var selectedFreak: Freak?

    var searchText = ""
    
    var filteredFreaks: [Freak] {
        if searchText.isEmpty {
            return freaks
        }
        return freaks.filter { freak in
            freak.fullName.localizedCaseInsensitiveContains(searchText) || freak.team.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    // Inputs for the "New feedback" step.
    var type: FeedbackKind = .kudos
    var message = ""

    // Outputs the View observes.
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    private(set) var didSend = false

    private let service: FeedbackService

    init(service: FeedbackService = LiveFeedbackService()) {
        self.service = service
    }

    var canSend: Bool {
        selectedFreak != nil && !message.isEmpty && !isLoading
    }

    func loadFreaks() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            freaks = try await service.fetchFreaks()
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }

    func send() async {
        guard let recipient = selectedFreak else { return }
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            try await service.submit(
                NewFeedbackRequest(
                    recipientId: recipient.id,
                    type: type,
                    message: message.trimmingCharacters(in: .whitespacesAndNewlines)
                )
            )
            didSend = true
        } catch let error as APIError {
            errorMessage = error.userMessage
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
