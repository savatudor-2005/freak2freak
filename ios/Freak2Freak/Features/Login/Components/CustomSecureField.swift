import SwiftUI

struct CustomSecureField: View {
    @State private var password: String = ""
    @State private var isSecure: Bool = false

    let textAreaMaxWidth: CGFloat = 326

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
        .frame(maxWidth: textAreaMaxWidth)
        .padding(.vertical, Padding.lg2)
        .padding(.leading, Padding.lg2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.bgSurface)
        )
    }
}

#Preview {
    CustomSecureField()
}
