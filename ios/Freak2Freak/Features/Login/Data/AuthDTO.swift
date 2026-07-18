import Foundation

/// DTOs: the exact JSON shapes exchanged with the backend. They stay in the
/// data layer; `toDomain()` maps them to domain entities so the wire format
/// never leaks into the UI.

// MARK: - Request

/// Body of `POST /auth/login`.
struct LoginRequestDTO: Encodable {
    let email: String
    let password: String
}

// MARK: - Response

/// Response of `POST /auth/login`.
struct LoginResponseDTO: Decodable {
    let token: String
    let user: UserDTO
}

/// The `user` object; field names match the JSON, so no `CodingKeys` needed.
struct UserDTO: Decodable {
    let id: String
    let fullName: String
    let initials: String
    let email: String
    let team: String
    let location: String
    let avatarColor: String
}

// MARK: - Mapping: DTO -> Domain

extension LoginResponseDTO {
    func toDomain() -> AuthSession {
        AuthSession(token: token, user: user.toDomain())
    }
}

extension UserDTO {
    func toDomain() -> AuthUser {
        AuthUser(
            id: id,
            fullName: fullName,
            initials: initials,
            email: email,
            team: team,
            location: location,
            avatarColor: avatarColor
        )
    }
}
