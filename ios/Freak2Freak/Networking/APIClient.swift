import Foundation

/// Generic transport: turns an ``Endpoint`` into a decoded value. The only type
/// that touches `URLSession` — repositories depend on it, not on URLSession.
/// An `actor` so the token store is reached safely from any task.
actor APIClient {
    static let shared = APIClient()

    private let session: URLSession
    private let baseURL: URL
    private let tokenStore: TokenStore
    private let decoder: JSONDecoder

    init(
        session: URLSession = .shared,
        baseURL: URL = APIConfig.baseURL,
        tokenStore: TokenStore = KeychainTokenStore.shared
    ) {
        self.session = session
        self.baseURL = baseURL
        self.tokenStore = tokenStore

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601   // backend emits ISO-8601 timestamps
        self.decoder = decoder
    }

    /// Send a request and decode its JSON body into `Response`.
    func send<Response: Decodable>(_ endpoint: Endpoint) async throws -> Response {
        let data = try await perform(endpoint)
        do {
            return try decoder.decode(Response.self, from: data)
        } catch {
            throw APIError.decoding(String(describing: error))
        }
    }

    /// Send a request that returns no body (e.g. `204` on logout).
    func sendExpectingNoContent(_ endpoint: Endpoint) async throws {
        _ = try await perform(endpoint)
    }

    /// Runs the request and maps transport/HTTP failures to ``APIError``.
    private func perform(_ endpoint: Endpoint) async throws -> Data {
        let token = await tokenStore.token
        let request = try endpoint.urlRequest(baseURL: baseURL, token: token)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw APIError.transport(error.localizedDescription)
        }

        guard let http = response as? HTTPURLResponse else {
            throw APIError.transport("Response was not an HTTP response")
        }

        guard (200..<300).contains(http.statusCode) else {
            // Surface the backend error envelope's code + message when present.
            let envelope = try? decoder.decode(APIErrorEnvelope.self, from: data)
            throw APIError.server(
                status: http.statusCode,
                code: envelope?.error,
                message: envelope?.message
            )
        }

        return data
    }
}

/// Backend error shape: `{ "error": "code", "message": "text" }`.
private struct APIErrorEnvelope: Decodable {
    let error: String
    let message: String
}
