import SwiftUI

struct ModalNewFeedback: View {
    let recipientName: String?
    var onBack: () -> Void
    var onSend: () -> Void

    var body: some View {
        VStack(spacing: Padding.xl) {

            FeedbackSheet(recipientName: recipientName, onBack: onBack)
                .padding(.top, Padding.xxxl2)
                .padding(.horizontal, Padding.xl)

            RecipientSelectorView(selectedName: recipientName ?? "")

            FeedbackTypeView()

            MessageInputView()

            Spacer()

            PrimaryButton(label: "Send It", systemImage: "bolt") {
                onSend()
            }
            .padding(.horizontal, Padding.xl2)
            .padding(.bottom, Padding.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgBase.ignoresSafeArea())
    }
}

#Preview {
    ModalNewFeedback(recipientName: "Mihai", onBack: {}, onSend: {})
}
