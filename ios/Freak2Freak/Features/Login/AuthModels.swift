import Foundation

struct LoginRequest: Encodable {
    let email: String
    let password: String
}

struct LoginResponse: Decodable {
    let token: String
    let user: User
}

struct User: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let fullName: String
    let initials: String
    let email: String
    let team: String
    let location: String
    let avatarColor: String
}
