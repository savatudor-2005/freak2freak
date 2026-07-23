import Foundation

extension FeedbackKind {
    var iconName: String {
        switch self {
        case .kudos: return "bolt"
        case .grow: return "leaf"
        }
    }
}
