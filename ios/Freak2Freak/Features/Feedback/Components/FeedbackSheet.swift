import SwiftUI

struct FeedbackSheet: View {
    var body: some View {
        topStack
    }
    private var topStack: some View {
        HStack {
            Button {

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
    FeedbackSheet()
}
