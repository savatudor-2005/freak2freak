import Foundation

// MARK: - TODO (students)
//
// Model the JSON the backend returns for the profile screen. Plain `Codable`
// used directly — see `AuthModels.swift` for the reference shape. Note there is
// already a `User` model in the Login feature you can reuse if the API returns
// the same shape.

/// The current user's profile plus their feedback counts.

struct Profile: Equatable, Decodable, Sendable {
    let user: User
    let stats: Stats
}

struct Stats: Equatable, Decodable, Sendable {
    let received: Int
    let given: Int
    let thisWeek: Int
}
