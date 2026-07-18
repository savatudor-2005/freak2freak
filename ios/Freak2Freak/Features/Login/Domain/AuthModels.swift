import Foundation

/// The authenticated user as the domain understands it — free of JSON concerns.
/// The data layer maps server DTOs into this (see `AuthDTO.swift`); UI depends
/// on this, never on the wire format.
struct AuthUser: Identifiable, Equatable, Sendable {
    let id: String
    let fullName: String
    let initials: String
    let email: String
    let team: String
    let location: String
    let avatarColor: String
}

/// The result of a successful authentication: who logged in, plus their token.
struct AuthSession: Equatable, Sendable {
    let token: String
    let user: AuthUser
}
