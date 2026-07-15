import SwiftUI

struct FeedbackSheet: View {
    var body: some View {
        ZStack {
            Color.bgSurface

            VStack(alignment: .leading) {
                Spacer(minLength: Padding.xxl)

                topStack

                Spacer(minLength: .infinity)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .ignoresSafeArea()
    }
    private var topStack: some View {
        HStack {
            Button {

            } label: {
                Image(systemName: "chevron.left")
            }
            
            Text("New Feedback")
                .font(.spacegrotesk(.bold, size: 22))
                .padding(.leading, Padding.sm2)
        }
        .foregroundStyle(Color.textPrimary)
        .padding(.leading, Padding.lg2)
        .padding(.top, Padding.xxl)
    }
}

#Preview {
    FeedbackSheet()
}
