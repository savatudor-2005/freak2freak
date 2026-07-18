import SwiftUI

struct RecipientSelectorView: View {
    let selectedName: String
    let frameSize: CGFloat = 36

    private var selectedInitials: String {
        let parts = selectedName.split(separator: " ")
        let letters = parts.compactMap { $0.first }
        return String(letters.prefix(2)).uppercased()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            textFor
                .padding(.leading, Padding.xl)

            HStack(alignment: .center, spacing: Padding.md) {
                textSelectedInitials

                textSelectedName

                Spacer()
            }
            .padding(Padding.md)
            .background(Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .padding(.horizontal, Padding.xl2)
        }
    }

    private var textFor: some View {
        Text("FOR")
            .font(.inter(.semibold, 12))
            .foregroundColor(Color.textMuted)
    }

    private var textSelectedInitials: some View {
        Text(selectedInitials)
            .font(.spacegrotesk(.bold, size: 12))
            .foregroundColor(Color.bgBase)
            .frame(width: frameSize, height: frameSize)
            .background(Color.avatar5)
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
    }

    private var textSelectedName: some View {
        Text(selectedName)
            .font(.inter(.medium, 15))
            .foregroundColor(Color.textPrimary)
    }
}

#Preview {
    RecipientSelectorView(selectedName: "Marius Cîmpean")
}
