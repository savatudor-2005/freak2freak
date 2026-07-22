import Foundation


struct FreakResponse: Decodable {
    let items: [Freak]
}

struct Freak: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let fullName: String
    let team: String
    let location: String
    let initials: String
    let avatarColor: String
}

struct NewFeedbackRequest: Encodable {
    let recipientId: String
    let type: FeedbackKind
    let message: String
}

enum FeedbackKind: String, Encodable, Sendable {
    case kudos = "kudos"
    case grow = "grow"

    var displayName: String {
        switch self {
        case .kudos: return "Kudos"
        case .grow: return "Grow"
        }
    }
}
