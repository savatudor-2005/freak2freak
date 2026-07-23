import Foundation

struct Feedback: Identifiable, Equatable, Sendable {
    let id: String
    let author: FeedbackUser
    let recipient: FeedbackUser
    let type: FeedbackKind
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
    let type: FeedbackKind
    let message: String
    let createdAt: Date
}


extension User {
    var firstName: String {
        let trimmedName = fullName.trimmingCharacters(in: .whitespaces)
        return trimmedName.split(separator: " ").first.map(String.init) ?? trimmedName
    }
}
