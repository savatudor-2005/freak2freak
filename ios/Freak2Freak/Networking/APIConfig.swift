import Foundation

/// API environment configuration. Change `baseURL` to target another backend
/// (or drive it from an `.xcconfig` per scheme in a real app).
enum APIConfig {
    /// Base URL every ``Endpoint`` resolves against. `localhost` works from the
    /// simulator; on a device use your Mac's LAN IP (e.g. `http://192.168.1.10:8080/v1`).
    static let baseURL = URL(string: "http://localhost:8080/v1")!
}
