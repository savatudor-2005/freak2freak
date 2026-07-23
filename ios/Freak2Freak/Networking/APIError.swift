import Foundation

/// Everything that can go wrong talking to the API. `.server` also carries the
/// backend's error envelope (`{ "error": ..., "message": ... }`).
enum APIError: Error, Equatable {
    case invalidURL
    case notAuthenticated  // authed endpoint called with no token
    case transport(String)  // request never reached the server
    case decoding(String)  // body didn't match the expected DTO
    case server(status: Int, code: String?, message: String?)

    /// Message safe to show in the UI.
    var userMessage: String {
        switch self {
        case .invalidURL, .decoding:
            return "Something went wrong. Please try again."
        case .notAuthenticated:
            return "Your session has expired. Please log in again."
        case .transport:
            return
                "Can't reach the server. Check your connection and try again."
        case .server(let status, let code, let message):

            switch code {
            case "invalid_credentials":
                return "Wrong email or password. Please try again."
            default:
                return message ?? "Something went wrong. Please try again."
            }
        }
    }
}
