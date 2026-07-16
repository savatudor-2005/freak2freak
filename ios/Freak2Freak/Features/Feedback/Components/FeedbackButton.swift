import SwiftUI

struct FeedbackButton: View {
    let textAreaMaxWidth: CGFloat = 326
    let logInButtonPadding: CGFloat = 52
    let boltSizes: CGFloat = 18
    
    var body: some View {
        submitButton
    }

    private var submitButton: some View {
        VStack {
            Button(action: {
               
            }) {
                Text("Send It")
                    .font(.spacegrotesk(.bold, size: 17))
                
                Image(systemName: "bolt")
                    .frame(width: boltSizes, height: boltSizes)
                    .padding(.leading, Padding.sm)
            }
            .foregroundStyle(Color.textPrimary)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.accentDefault)
            )
        }
    }
}

#Preview {
    FeedbackButton()
}
