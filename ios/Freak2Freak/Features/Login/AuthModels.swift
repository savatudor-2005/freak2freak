import Foundation

/// The JSON shapes exchanged with `/auth`. These `Codable` models are used
/// directly by the service and the ViewModel — no separate DTO/domain split.

/// Body of `POST /auth/login`.
struct LoginRequest: Encodable {
    let email: String
    let password: String
}

/// Response of `POST /auth/login`.
struct LoginResponse: Decodable {
    let token: String
    let user: User
}

/// The authenticated user. Field names match the JSON, so no `CodingKeys`.
struct User: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let fullName: String
    let initials: String
    let email: String
    let team: String
    let location: String
    let avatarColor: String
}
