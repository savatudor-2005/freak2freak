import Foundation

// MARK: - TODO (students)
//
// Model the JSON for the feedback feature: the list of people you can send
// feedback to ("freaks"), and the body you POST to create feedback. Plain
// `Codable` used directly — see `AuthModels.swift` for the reference shape.

struct FreakResponse: Decodable {
    let items: [Freak]
}

/// A person you can send feedback to (used by the "Pick a freak" sheet).
struct Freak: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let fullName: String
    let team: String
    let location: String
    let initials: String
    let avatarColor: String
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
