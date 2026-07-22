import SwiftUI

struct FeedbackTypeView: View {
    @Binding var selection: FeedbackKind

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            typeTitle

            HStack(spacing: Padding.sm) {
                feedbackButton(for: .kudos)

                feedbackButton(for: .grow)
            }
            .padding(.horizontal, Padding.xxl)
        }
    }

    private func feedbackButton(for kind: FeedbackKind) -> some View {
        let isSelected = selection == kind
        return Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                selection = kind
            }
        }) {
            HStack {
                Image(systemName: kind == .kudos ? "bolt" : "leaf")
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundColor(Color.textPrimary)

                Text(kind.displayName)
                    .font(.inter(isSelected ? .semibold : .regular, 15))
                    .foregroundColor(
                        isSelected ? Color.textPrimary : Color.textSecondary
                    )
                    .padding(.leading, Padding.xs)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(isSelected ? Color.accentDefault : Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
        }
        .buttonStyle(.plain)
    }

    private var typeTitle: some View {
        Text("TYPE")
            .font(.inter(.semibold, 12))
            .foregroundColor(Color.textMuted)
            .padding(.leading, Padding.xl)
    }
}

#Preview {
    FeedbackTypeView(selection: .constant(.kudos))
}
