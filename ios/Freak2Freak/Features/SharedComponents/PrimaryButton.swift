import SwiftUI

struct PrimaryButton: View {
    let label: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Padding.xl) {
                Text(label)
                    .font(.spacegrotesk(.bold, size: 17))
                Image(systemName: systemImage)
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .foregroundColor(.white)
        .padding(.vertical, Padding.lg2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.accentDefault)
        )
    }
}

#Preview{
    PrimaryButton(label: "Log In", systemImage: "arrow.right")
    {
        
    }
}
