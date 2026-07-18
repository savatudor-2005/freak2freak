import SwiftUI

struct SplashView: View {
    @Environment(Router.self) private var router

    let logoSize: CGFloat = 72

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            titleScreen
        }
        .task {
            try? await Task.sleep(for: .seconds(1.5))
            // Session restore: skip login if a token was persisted. (Production
            // would also validate it and fall back to login when expired.)
            let hasSession = await KeychainTokenStore.shared.token != nil
            router.navigate(to: hasSession ? .home : .login)
        }
    }

    private var titleScreen: some View {
        VStack {
            Image("logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: logoSize, height: logoSize)
                .cornerRadius(20)

            Text("freak2freak")
                .padding(.top, Padding.xl)
                .font(.spacegrotesk(.bold, size: 32)).foregroundColor(
                    Color.textPrimary
                )
                .multilineTextAlignment(.center)

            VStack(spacing: Padding.xs2) {
                Text("Feedback, not evaluations.")
                Text("From one freak to another.")
            }
            .padding(.top, Padding.md)
            .font(.inter(.regular, 16))
            .foregroundColor(Color.textSecondary)
            .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    let previewRouter = Router()

    SplashView()
        .environment(previewRouter)
}
