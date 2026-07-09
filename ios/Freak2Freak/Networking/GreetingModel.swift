import Foundation

struct GreetingModel: Codable, Sendable {
    let message: String

    enum CodingKeys: String, CodingKey {
        case message
    }
}
