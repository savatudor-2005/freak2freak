import Foundation

/// API environment configuration. Change `baseURL` to target another backend
/// (or drive it from an `.xcconfig` per scheme in a real app).
enum APIConfig {
    /// Base URL every ``Endpoint`` resolves against.
    static let baseURL = URL(string: "https://f2f.techmeetup.dev/v1")!
}
