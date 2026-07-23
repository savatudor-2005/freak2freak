import SwiftUI

struct CustomSecureField: View {
    @Binding var password: String
    @Binding var isSecure: Bool
    var hasError: Bool = false

    var body: some View {
        HStack {
            ZStack {
                TextField(
                    "",
                    text: $password,
                    prompt:
                        Text("Enter your Password")
                        .foregroundStyle(Color.textMuted)
                )
                .opacity(isSecure ? 1 : 0)

                SecureField(
                    "",
                    text: $password,
                    prompt:
                        Text("Enter your Password")
                        .foregroundStyle(Color.textMuted)
                )
                .opacity(isSecure ? 0 : 1)
            }

            Button {
                isSecure.toggle()
            } label: {
                if isSecure {
                    Image(systemName: "eye")
                } else {
                    Image(systemName: "eye.slash")
                }
            }
            .foregroundStyle(Color.textMuted)
            .padding(.trailing, Padding.lg2)
        }
        .foregroundColor(.white)
        .padding(.vertical, Padding.lg2)
        .padding(.leading, Padding.lg2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.bgSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Radius.card)
                .stroke(hasError ? Color.destructive : Color.clear, lineWidth: 1)
        )
    }
}

#Preview {
    VStack(spacing: 20) {
        CustomSecureField(password: .constant(""), isSecure: .constant(false))
        CustomSecureField(password: .constant(""), isSecure: .constant(false), hasError: true)
    }
    .padding()
}
