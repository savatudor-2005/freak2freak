import SwiftUI

struct ModalNewFeedback: View {
    var body: some View {
        VStack(spacing: Padding.xl) {
            FeedbackSheet()
                .padding(.top, Padding.xxl)
                .padding(.horizontal, Padding.xl)

            RecipientSelectorView()

            FeedbackTypeView()

            MessageInputView()

            Spacer()

            PrimaryButton(label: "Send It", systemImage: "bolt")
            {
                //action
            }
                .padding(.horizontal, Padding.xl2)
                .padding(.bottom, Padding.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgBase.ignoresSafeArea())
    }
}

#Preview {
    ModalNewFeedback()
}
