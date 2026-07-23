import SwiftUI

struct LoginView: View {
    @Environment(Router.self) private var router

    @State private var viewModel = LoginViewModel()
    @State private var isPasswordRevealed = false

    let titleApp: String = "freak\n2freak"
    let titleDescription: String = "Feedback, not evaluations.\nFrom one freak to another."
    let topSpacing: CGFloat = 180
    let logInButtonPadding: CGFloat = 52

    private var hasError: Bool {
        viewModel.errorMessage != nil
    }

    var body: some View {
        ZStack(alignment: .center) {
            Color.bgBase
                .ignoresSafeArea()

            titleComponents

            loginFields
        }
        .onAppear {
            viewModel.reset()
            isPasswordRevealed = false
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
        @Bindable var viewModel = viewModel

        return VStack {
            Spacer()

            TextField(
                "",
                text: $viewModel.email,
                prompt: Text("Enter your email")
                    .foregroundColor(.textMuted)
            )
            .textInputAutocapitalization(.never)
            .keyboardType(.emailAddress)
            .autocorrectionDisabled()
            .padding(.vertical, Padding.lg2)
            .padding(.leading, Padding.lg2)
            .foregroundStyle(Color.textPrimary)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.bgSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Radius.card)
                    .stroke(hasError ? Color.destructive : Color.clear, lineWidth: 1)
            )
            .padding(.horizontal, Padding.xxl)

            CustomSecureField(
                password: $viewModel.password,
                isSecure: $isPasswordRevealed,
                hasError: hasError
            )
                .padding(.top, Padding.md)
                .padding(.horizontal, Padding.xxl)

            if let errorMessage = viewModel.errorMessage {
                HStack(spacing: Padding.xs) {
                    Image(systemName: "exclamationmark.triangle")
                        .foregroundStyle(Color.destructive)
                        .padding(.trailing, Padding.sm)

                    Text(errorMessage)
                        .font(.interLabel)
                        .foregroundStyle(.destructive)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Padding.sm2)
                .padding(.horizontal, Padding.xxl)
            }

            PrimaryButton(label: "Log In", systemImage: "arrow.right") {
                logIn()
            }
            .disabled(!viewModel.canSubmit)
            .opacity(viewModel.canSubmit ? 1 : 0.6)
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                }
            }
            .padding(.top, Padding.lg)
            .padding(.horizontal, Padding.xxl)
        }
        .padding(.bottom, logInButtonPadding)
    }

    private func logIn() {
        Task {
            await viewModel.logIn()
            if viewModel.didAuthenticate {
                router.navigate(to: .home)
            }
        }
    }
}

#Preview {
    let previewRouter = Router()

    LoginView()
        .environment(previewRouter)
}
