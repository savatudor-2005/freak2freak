import SwiftUI

struct LogoutButtonView: View {
    @Environment(Router.self) private var router

    private let authRepository: AuthRepository = DefaultAuthRepository()

    var frameLogoutWidth: CGFloat = 334
    var frameLogoutHeight: CGFloat = 56

    var body: some View {
        Button(action: logOut) {
            HStack(spacing: Padding.md) {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .fontWeight(.semibold)
                    .padding(.leading, Padding.lg)
                
                Text("Log out")
                    .font(.inter(.medium, 15))
                    .foregroundColor(Color.destructive)
                    .padding(.leading, Padding.md)
                
                Spacer()
            }
            .padding(Padding.md)
            .foregroundColor(Color.destructive)
            .frame(width: .infinity, height: frameLogoutHeight)
            .background(Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
        }
        .buttonStyle(.plain)
    }

    private func logOut() {
        Task {
            await authRepository.logout()   // revokes + clears the token
            router.popToRoot()
            router.navigate(to: .login)
        }
    }
}

#Preview {
    LogoutButtonView()
        .environment(Router())
}
