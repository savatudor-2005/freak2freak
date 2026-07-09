import SwiftUI

extension Font {
    static func title() -> Font {
        .system(.largeTitle, design: .rounded, weight: .bold)
    }

    static func body() -> Font {
        .system(.body, design: .default)
    }
}
