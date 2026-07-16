import SwiftUI

struct MessageInputView: View {
    @State private var messageText: String = "Your code review on the auth PR was really helpful and kind."
    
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
            .font(.inter(.semibold,size: 12))
            .foregroundColor(Color.textMuted)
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
            .onChange(of: messageText) { oldValue, newValue in
                    if newValue.count > maxCharacters {
                        messageText = String(newValue.prefix(maxCharacters))
                    }
            }
    }
    
    private var textMessageCount: some View {
        Text("\(messageText.count) / \(maxCharacters)")
            .font(.inter(.regular, size: 12))
            .foregroundColor(messageText.count < maxCharacters ? Color.textMuted : Color.destructive)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.top, Padding.sm)
    }
}

#Preview {
    MessageInputView()
}
