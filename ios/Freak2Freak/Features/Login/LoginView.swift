import SwiftUI

struct LoginView: View {
    @Environment(Router.self) private var router

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure = true

    let text: String = "freak\n2freak"
    let topSpacing: CGFloat = 180
    let textAreaMaxWidth: CGFloat = 326
    let logInButtonPadding: CGFloat = 56

    var body: some View {
        ZStack(alignment: .center) {
            Color.bgBase

            title

            loginFields
        }
        .ignoresSafeArea()
    }

    private var title: some View {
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

    private var loginFields: some View {
        VStack {
            Spacer()

            TextField(
                "",
                text: $email,
                prompt: Text("Enter your email")
                    .foregroundColor(.textMuted)
            )
            .frame(maxWidth: textAreaMaxWidth)
            .padding(.vertical, Padding.lg2)
            .padding(.leading, Padding.lg2)
            .foregroundColor(.white)
            .foregroundStyle(Color.textPrimary)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.bgSurface)
            )

            CustomSecureField()
                .padding(.top, Padding.md)

            Button(action: {
                router.navigate(to: .home)
            }) {
                Text("Log In")
                Image(systemName: "arrow.right")
                    .padding(.leading, Padding.sm)
            }
            .foregroundColor(.white)
            .frame(maxWidth: textAreaMaxWidth)
            .padding(.vertical, Padding.lg2)
            .padding(.leading, Padding.lg2)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.accentDefault)
            )
            .font(.body).fontWeight(.bold)
            .padding(.top, Padding.lg)
        }
        .padding(.bottom, logInButtonPadding)
    }
}

#Preview {
    let previewRouter = Router()

    LoginView()
        .environment(previewRouter)
}
