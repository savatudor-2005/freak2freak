import SwiftUI

struct ModalNewFeedback: View {
    @Bindable var viewModel: NewFeedbackViewModel
    var onBack: () -> Void
    var onSend: () -> Void

    var body: some View {
        VStack(spacing: Padding.xl) {
            FeedbackSheet(recipient: viewModel.selectedFreak, onBack: onBack)
                .padding(.top, Padding.xxxl2)
                .padding(.horizontal, Padding.xl)

            RecipientSelectorView( selectedName: viewModel.selectedFreak?.fullName ?? "", avatarColor: viewModel.selectedFreak?.avatarColor ?? "avatar1"
                    )

            FeedbackTypeView(selection: $viewModel.type)

            MessageInputView(message: $viewModel.message)

            Spacer()

            PrimaryButton(label: "Send It", systemImage: viewModel.type.iconName, action: onSend)
                .disabled(!viewModel.canSend)
                .opacity(viewModel.canSend ? 1 : 0.6)
                .overlay {
                    if viewModel.isLoading { ProgressView().tint(.white) }
                }
                .padding(.horizontal, Padding.xl2)
                .padding(.bottom, Padding.xl)

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(.interBody)
                    .foregroundStyle(.destructive)
                    .padding(.horizontal, Padding.xl2)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgBase.ignoresSafeArea())
    }
}

#Preview {
    ModalNewFeedback(
        viewModel: NewFeedbackViewModel(),
        onBack: {},
        onSend: {}
    )
}
