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
                    .padding(.horizontal, Padding.xl)

                Text(text)
                    .font(.largeTitle)
                    .foregroundStyle(.textPrimary)
                    .padding(.horizontal, Padding.xxl)
                    .padding(.top, Padding.md)

                Text("Feedback, not evaluations.")
                    .foregroundStyle(.textSecondary)
                    .padding(.horizontal, Padding.xxl)
                    .padding(.top, Padding.sm2)

                Text("From one freak to another.")
                    .foregroundStyle(.textSecondary)
                    .padding(.horizontal, Padding.xxl)
                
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
