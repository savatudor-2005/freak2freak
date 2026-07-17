import SwiftUI

extension Font {
    enum Inter {
        case regular, medium, semibold
        var value: String {
            switch self {
            case .regular: return "Inter18pt-Regular"
            case .medium: return "Inter18pt-Medium"
            case .semibold: return "Inter18pt-SemiBold"
            }
        }
    }

    static func inter(_ type: Inter, _ size: CGFloat) -> Font {
        .custom(type.value, size: size)
    }


    static let interBody = Font.inter(.regular, 16)
    static let interCaption = Font.inter(.regular, 11)
    static let interLabel = Font.inter(.medium, 14)
    static let interBold = Font.inter(.semibold, 18)

    enum SpaceGrotesk { case bold }
    
    static func spacegrotesk(_ type: SpaceGrotesk, size: CGFloat) -> Font {
        .custom("SpaceGrotesk-Bold", size: size)
    }
    
    static let spaceGroteskTitle = Font.spacegrotesk(.bold, size: 32)
}
