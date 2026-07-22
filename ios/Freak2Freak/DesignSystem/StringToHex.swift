import SwiftUI

extension Color {
    init(hex: String) {
        var hexString = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexString = hexString.replacingOccurrences(of: "#", with: "")

        var rgbValue: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&rgbValue)

        let r: Double
        let g: Double
        let b: Double
        let a: Double

        switch hexString.count {
        case 6:  // RGB (24-bit)
            r = Double((rgbValue >> 16) & 0xFF) / 255
            g = Double((rgbValue >> 8) & 0xFF) / 255
            b = Double(rgbValue & 0xFF) / 255
            a = 1.0
        case 8:  // ARGB (32-bit)
            a = Double((rgbValue >> 24) & 0xFF) / 255
            r = Double((rgbValue >> 16) & 0xFF) / 255
            g = Double((rgbValue >> 8) & 0xFF) / 255
            b = Double(rgbValue & 0xFF) / 255
        default:
            r = 1.0
            g = 0.0
            b = 1.0
            a = 1.0
        }

        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}
