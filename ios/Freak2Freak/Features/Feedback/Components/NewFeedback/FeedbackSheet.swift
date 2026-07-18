import SwiftUI

struct FeedbackSheet: View {
    let recipientName: String?
    var onBack: () -> Void
    
    var body: some View {
        HStack {
            Button {
                onBack()
            } label: {
                Image(systemName: "chevron.left")
            }

            Text("New Feedback")
                .font(.spacegrotesk(.bold, size: 22))
                .padding(.leading, Padding.sm2)

            Spacer()
        }
        .foregroundStyle(Color.textPrimary)
    }
}

#Preview {
    FeedbackSheet(recipientName: "Mihai", onBack: {})
}
