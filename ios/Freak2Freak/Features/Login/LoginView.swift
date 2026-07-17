import SwiftUI

struct LoginView: View {
    @Environment(Router.self) private var router

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure = true

    let titleApp: String = "freak\n2freak"
    let titleDescription: String = "Feedback, not evaluations.\nFrom one freak to another."
    let topSpacing: CGFloat = 180
    let logInButtonPadding: CGFloat = 52

    var body: some View {
        ZStack(alignment: .center) {
            Color.bgBase
                .ignoresSafeArea()

            titleComponents

            loginFields
        }
    }

    private var titleComponents: some View {
        VStack(alignment: .leading) {
            Spacer(minLength: topSpacing)

            Image("logo")
                .padding(.horizontal, Padding.xl)

            Text(titleApp)
                .font(.spaceGroteskTitle)
                .foregroundStyle(.textPrimary)
                .padding(.horizontal, Padding.xxl)
                .padding(.top, Padding.md)

            Text(titleDescription)
                .font(.interBody)
                .foregroundStyle(.textSecondary)
                .padding(.horizontal, Padding.xxl)
                .padding(.top, Padding.sm2)

            Spacer(minLength: .infinity)

        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var loginFields: some View {
        VStack {
            Spacer()

            TextField(
                "",
                text: $email,
                prompt: Text("Enter your email")
                    .foregroundColor(.textMuted)
            )
            .padding(.vertical, Padding.lg2)
            .padding(.leading, Padding.lg2)
            .foregroundStyle(Color.textPrimary)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.bgSurface)
            )
            .padding(.horizontal, Padding.xxl)

            CustomSecureField()
                .padding(.top, Padding.md)
                .padding(.horizontal, Padding.xxl)

            PrimaryButton(label: "Log In", systemImage: "arrow.right") {
                router.navigate(to: .home)
            }
            .padding(.top, Padding.lg)
            .padding(.horizontal, Padding.xxl)
        }
        .padding(.bottom, logInButtonPadding)
    }
}

#Preview {
    let previewRouter = Router()

    LoginView()
        .environment(previewRouter)
}
