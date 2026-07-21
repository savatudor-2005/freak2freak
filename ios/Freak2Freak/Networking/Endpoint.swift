import Foundation

/// A self-describing API endpoint: a value that turns itself into a `URLRequest`.
/// Each feature builds its endpoints inline in its own service (see `AuthService`).
struct Endpoint {
    let path: String                 // appended to APIConfig.baseURL, e.g. "/auth/login"
    let method: HTTPMethod
    var queryItems: [URLQueryItem] = []
    var body: Data? = nil            // already-encoded JSON for POST/PUT
    var requiresAuth: Bool = true    // attaches the bearer token when true

    /// Build an endpoint whose body is an `Encodable` value serialized to JSON.
    static func json<Body: Encodable>(
        _ path: String,
        method: HTTPMethod,
        body: Body,
        requiresAuth: Bool = true
    ) throws -> Endpoint {
        Endpoint(
            path: path,
            method: method,
            body: try JSONEncoder().encode(body),
            requiresAuth: requiresAuth
        )
    }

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
