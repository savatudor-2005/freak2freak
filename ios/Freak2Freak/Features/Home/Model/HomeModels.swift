import Foundation

// MARK: - TODO (students)
//
// Model the JSON the backend returns for the home feed. These are plain
// `Codable` structs used directly by the service and ViewModel — there is no
// separate DTO/domain split (see `AuthModels.swift` for the reference shape).
//
// Adjust the fields below to match the real API response, then wire them up in
// `HomeService` and `HomeViewModel`.

/// A single feedback item shown in the home feed.
struct Feedback: Identifiable, Equatable, Decodable, Sendable {
    let id: String
    let authorName: String
    let authorInitials: String
    let message: String
    let type: String          // e.g. "KUDOS" / "GROW"
    let direction: Direction  // received vs. given, relative to the current user
    let createdAt: Date

    enum Direction: String, Decodable, Sendable {
        case received
        case given
    }
}
