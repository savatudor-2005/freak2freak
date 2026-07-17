import SwiftUI

struct FeedbackTypeView: View {
    @State private var selectedType: FeedbackType = .kudos

    enum FeedbackType: String {
        case kudos = "Kudos"
        case grow = "Grow"
    }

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

    private func feedbackButton(for type: FeedbackType) -> some View {
        let isSelected = selectedType == type
        return Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedType = type
            }
        }) {
            HStack {
                Image(systemName: type == .kudos ? "bolt" : "leaf")
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundColor(Color.textPrimary)

                Text(type.rawValue)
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
    FeedbackTypeView()
}
