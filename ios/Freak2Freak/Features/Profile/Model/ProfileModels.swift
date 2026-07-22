import Foundation

struct Profile: Equatable, Decodable, Sendable {
    let user: User
    let stats: Stats
}

struct Stats: Equatable, Decodable, Sendable {
    let received: Int
    let given: Int
    let thisWeek: Int
}
