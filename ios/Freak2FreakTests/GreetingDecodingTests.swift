import Foundation
import Testing
@testable import Freak2Freak

struct GreetingDecodingTests {
    @Test
    func decodesMessageField() throws {
        let json = Data(#"{ "message": "Hello World" }"#.utf8)
        let greeting = try JSONDecoder().decode(GreetingModel.self, from: json)
        #expect(greeting.message == "Hello World")
    }
}
