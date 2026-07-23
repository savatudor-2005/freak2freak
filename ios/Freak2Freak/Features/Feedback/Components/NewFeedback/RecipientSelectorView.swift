import SwiftUI

struct RecipientSelectorView: View {
    let selectedName: String
    let avatarColor: String

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            textFor
                .padding(.leading, Padding.xl)

            HStack(alignment: .center, spacing: Padding.md) {
                AvatarView(initials: selectedName.initials, color: Color(hex: avatarColor), size: 12)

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

    private var textSelectedName: some View {
        Text(selectedName)
            .font(.inter(.medium, 15))
            .foregroundColor(Color.textPrimary)
    }
}

#Preview {
    RecipientSelectorView(selectedName: "Marius Cîmpean", avatarColor: "avatar5")
}
