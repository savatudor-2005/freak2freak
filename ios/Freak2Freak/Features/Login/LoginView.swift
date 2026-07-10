import SwiftUI

struct LoginView: View {
    let text: String = "freak\n2freak"
    let topSpacing: CGFloat = 180
    
    var body: some View {
        ZStack {
            Color.bgBase
            
            VStack(alignment: .leading) {
                Spacer(minLength: topSpacing)

                Image("logo")
                    .padding(.horizontal, 24)

                Text(text)
                    .font(.largeTitle)
                    .foregroundStyle(.textPrimary)
                    .padding(.horizontal, 32)
                    .padding(.top, 12)

                Text("Feedback, not evaluations.")
                    .foregroundStyle(.textSecondary)
                    .padding(.horizontal, 32)
                    .padding(.top, 10)

                Text("From one freak to another.")
                    .foregroundStyle(.textSecondary)
                    .padding(.horizontal, 32)
                
                Spacer(minLength: .infinity)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    LoginView()
}
