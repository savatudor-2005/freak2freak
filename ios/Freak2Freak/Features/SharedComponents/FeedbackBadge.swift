import SwiftUI

struct FeedbackBadge: View {
    let kind: FeedbackKind

    init(_ kind: FeedbackKind) {
        self.kind = kind
    }

    private var isKudos: Bool {
        kind == .kudos
    }

    var body: some View {
        Text(kind.displayName.uppercased())
            .font(.system(size: 12, weight: .semibold))
            .kerning(0.5)
            .foregroundColor(isKudos ? .textPrimary : .textSecondary)
            .padding(.horizontal, Padding.md)
            .padding(.vertical, Padding.xs2)
            .background(isKudos ? Color.accentDefault : Color.bgBadge)
            .clipShape(Capsule())
    }
}

#Preview {
    VStack(spacing: 20) {
        FeedbackBadge(.kudos)
        FeedbackBadge(.grow)
    }
    .padding()
}
