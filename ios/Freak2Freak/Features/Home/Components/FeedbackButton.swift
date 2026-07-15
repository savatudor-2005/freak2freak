import SwiftUI

struct FeedbackButton: View {
    let textAreaMaxWidth: CGFloat = 326
    let logInButtonPadding: CGFloat = 52
    let boltSizes: CGFloat = 18
    
    var body: some View {
        Spacer(minLength: 100)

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
            .frame(maxWidth: textAreaMaxWidth)
            .padding(.vertical, Padding.lg2)
            .padding(.leading, Padding.lg2)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.accentDefault)
            )
        }
        .padding(.bottom, logInButtonPadding)
    }
}

#Preview {
    FeedbackButton()
}
