import Foundation

/// A single feedback item shown in the home feed.
///
/// The JSON for each item is `author` / `recipient` objects (not flat fields).
/// The `direction` field is not in the JSON — the service stamps it based on
/// which `?direction=` query param produced the item, so the ViewModel can
/// keep its simple filter.
struct Feedback: Identifiable, Equatable, Sendable {
    let id: String
    let author: FeedbackUser
    let recipient: FeedbackUser
    let type: String
    let message: String
    let createdAt: Date
    let direction: DirectionType

    enum DirectionType: String, Sendable {
        case received
        case given
    }
}

struct FeedbackUser: Identifiable, Equatable, Sendable, Decodable {
    let id: String
    let fullName: String
    let initials: String
    let avatarColor: String
}

struct HomeFeedResponse: Decodable, Sendable {
    let items: [FeedbackDTO]
}

struct FeedbackDTO: Decodable, Sendable {
    let id: String
    let author: FeedbackUser
    let recipient: FeedbackUser
    let type: String
    let message: String
    let createdAt: Date
}
