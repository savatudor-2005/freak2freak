import Foundation

actor NetworkService {
    static let shared = NetworkService()

    private static let baseURL = "https://api.example.com/v1"

    private init() {}

    func fetchGreeting() async throws -> GreetingModel {
        // swap the stub for the live call when a backend exists
        GreetingModel(message: "Hello World")

        // guard let url = URL(string: "\(Self.baseURL)/greeting") else {
        //     throw NetworkError.invalidURL
        // }
        //
        // let (data, response) = try await URLSession.shared.data(from: url)
        //
        // guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
        //     throw NetworkError.requestFailed
        // }
        //
        // do {
        //     return try JSONDecoder().decode(GreetingModel.self, from: data)
        // } catch {
        //     throw NetworkError.decodingFailed
        // }
    }
}
