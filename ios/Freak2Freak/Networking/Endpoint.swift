import Foundation

/// A self-describing API endpoint: a value that turns itself into a `URLRequest`.
/// Declare endpoints as static factories per feature (see `AuthEndpoint.swift`).
struct Endpoint {
    let path: String                 // appended to APIConfig.baseURL, e.g. "/auth/login"
    let method: HTTPMethod
    var queryItems: [URLQueryItem] = []
    var body: Data? = nil            // already-encoded JSON for POST/PUT
    var requiresAuth: Bool = true    // attaches the bearer token when true

    func urlRequest(baseURL: URL, token: String?) throws -> URLRequest {
        guard var components = URLComponents(
            url: baseURL.appendingPathComponent(path),
            resolvingAgainstBaseURL: false
        ) else {
            throw APIError.invalidURL
        }
        if !queryItems.isEmpty { components.queryItems = queryItems }

        guard let url = components.url else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        if let body {
            request.httpBody = body
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        if requiresAuth {
            guard let token else { throw APIError.notAuthenticated }
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        return request
    }
}
