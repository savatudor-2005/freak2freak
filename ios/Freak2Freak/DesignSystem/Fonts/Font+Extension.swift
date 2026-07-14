import SwiftUI

extension Font {
    enum Inter {
        case regular
        case medium
        case semibold
        
        var value: String {
            switch self {
            case .regular:
                return "Inter18pt-Regular"
            case .medium:
                return "Inter18pt-Medium"
            case .semibold:
                return "Inter18pt-SemiBold"
                
            }
        }
    }
    
    static func inter(_ type: Inter, size: CGFloat) -> Font {
        .custom(type.value, size: size)
    }
    
    enum SpaceGrotesk{
        case bold
        
        var value: String {
            return "SpaceGrotesk-Bold"
        }
    }
    
    static func spacegrotesk(_ type: SpaceGrotesk, size: CGFloat) -> Font {
        .custom(type.value, size: size)
    }
}
