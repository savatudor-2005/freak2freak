import Foundation

// MARK: - TODO (students)
//
// Model the JSON for the feedback feature: the list of people you can send
// feedback to ("freaks"), and the body you POST to create feedback. Plain
// `Codable` used directly — see `AuthModels.swift` for the reference shape.

/// A person you can send feedback to (used by the "Pick a freak" sheet).
struct Freak: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let name: String
    let role: String
    let location: String
}

/// The JSON body for `POST /feedback`.
struct NewFeedbackRequest: Encodable {
    let recipientId: String
    let type: FeedbackKind
    let message: String
}

/// The kind of feedback, matching the backend's enum.
enum FeedbackKind: String, Encodable, Sendable {
    case kudos = "KUDOS"
    case grow = "GROW"
}
