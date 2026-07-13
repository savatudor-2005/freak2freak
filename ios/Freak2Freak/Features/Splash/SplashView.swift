
import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()
            VStack {
                Image("logo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 72, height: 72)
                    .cornerRadius(20)
                
                Text("freak2freak")
                    .padding(.top, Padding.xl)
                    .font(.system(size: 32))
                    .foregroundColor(Color.textPrimary)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 5) {
                    Text("Feedback, not evaluations.")
                    Text("From one freak to another.")
                }
                .padding(.top, Padding.md)
                .font(.system(size: 16))
                .foregroundColor(Color.textSecondary)
                .multilineTextAlignment(.center)
            }
        }
    }
}

#Preview {
    SplashView()
}
