import SwiftUI

enum FeedbackType: String {
    case kudos = "KUDOS"
    case grow = "GROW"
}

struct FeedbackTypeView: View {
    @State private var selectedType: FeedbackType = .kudos
    
    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            Text("TYPE")
                .font(.inter(.semibold,size: 12))
                .foregroundColor(Color.textMuted)
                .padding(.leading, Padding.xl)
            
            HStack(spacing: Padding.sm) {
                feedbackButton(for: .kudos)
                    .padding(.leading, Padding.xl)
                
                feedbackButton(for: .grow)
                    .padding(.trailing, Padding.xl)
            }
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
                            .font(.inter(isSelected ? .semibold : .regular, size: 15))
                            .foregroundColor(isSelected ? Color.textPrimary : Color.textSecondary)
                            .padding(.leading, Padding.xs)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(isSelected ? Color.accentDefault : Color.bgSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.card))
                }
                .buttonStyle(.plain)
    }
}

#Preview {
    FeedbackTypeView()
}
