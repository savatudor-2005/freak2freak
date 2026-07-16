import SwiftUI

struct MessageInputView: View {
    @State private var messageText: String = "Your code review on the auth PR was really helpful and kind."
    
    let maxCharacters: Int = 1000
    let padding: CGFloat = 28
    
    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            textMessage
            
            VStack(spacing: Padding.none) {
                textEditor
            }
            .padding(Padding.md)
            .background(Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .padding(.horizontal, padding)
            
            textMessageCount
        }
    }
    
    private var textMessage: some View {
        Text("MESSAGE")
            .font(.inter(.semibold,size: 12))
            .foregroundColor(Color.textMuted)
            .padding(.leading, Padding.xl)
            .padding(.bottom, Padding.sm)
    }
    
    private var textEditor: some View {
        TextEditor(text: $messageText)
            .font(.inter(.regular,size: 15))
            .foregroundColor(Color.textPrimary)
            .scrollContentBackground(.hidden)
            .frame(height: 130)
            .padding(.horizontal, Padding.lg)
            .padding(.top, Padding.lg)
    }
    
    private var textMessageCount: some View {
        Text("\(messageText.count) / \(maxCharacters)")
            .font(.inter(.regular, size: 12))
            .foregroundColor(Color.textMuted)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.trailing, Padding.xxl)
            .padding(.top, Padding.sm)
    }
}

#Preview {
    MessageInputView()
}
