import SwiftUI

struct MessageInputView: View {
    @Binding var message: String

    let maxCharacters: Int = 500

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            textMessage
                .padding(.leading, Padding.xl)

            VStack(spacing: Padding.none) {
                textEditor
            }
            .padding(Padding.md)
            .background(Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .padding(.horizontal, Padding.xl2)

            textMessageCount
                .padding(.trailing, Padding.xl2)
        }
    }

    private var textMessage: some View {
        Text("MESSAGE")
            .font(.inter(.semibold, 12))
            .foregroundColor(Color.textMuted)
            .padding(.bottom, Padding.sm)
    }

    private var textEditor: some View {
        TextEditor(text: $message)
            .font(.inter(.regular, 15))
            .foregroundColor(Color.textPrimary)
            .scrollContentBackground(.hidden)
            .frame(height: 130)
            .padding(.horizontal, Padding.lg)
            .padding(.top, Padding.lg)
            .onChange(of: message) { oldValue, newValue in
                if newValue.count > maxCharacters {
                    message = String(newValue.prefix(maxCharacters))
                }
            }
    }

    private var textMessageCount: some View {
        Text("\(message.count) / \(maxCharacters)")
            .font(.inter(.regular, 12))
            .foregroundColor(
                message.count < maxCharacters
                    ? Color.textMuted : Color.destructive
            )
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.top, Padding.sm)
    }
}

#Preview {
    MessageInputView(message: .constant(""))
}
