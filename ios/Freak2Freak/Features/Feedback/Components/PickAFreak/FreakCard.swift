import SwiftUI

struct FreakCard: View {
    let name: String
    let role: String
    let location: String
    let avatarColor: String
    let isSelected: Bool
    let nameFontSize: CGFloat = 20
    let descriptionFontSize: CGFloat = 15
    let frameSize: CGFloat = 55
    let itemsWidth: CGFloat = 320
    let cardWidth: CGFloat = 350

    private var initials: String {
        let parts = name.split(separator: " ")
        let letters = parts.compactMap { $0.first }
        return String(letters.prefix(2)).uppercased()
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                avatar
                VStack(alignment: .leading) {
                    personName
                    personDescription
                }
            }
            .frame(maxWidth: itemsWidth, alignment: .leading)
        }
        .frame(width: cardWidth)
        .padding(.vertical, Padding.sm2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(isSelected ? Color.accentDefault : Color.bgSurface)
        )
    }

    private var avatar: some View {
        Text(initials)
            .font(Font.system(size: nameFontSize))
            .frame(width: frameSize, height: frameSize)
            .background(Color(hex: avatarColor))
            .cornerRadius(Radius.avatar)
    }

    private var personName: some View {
        Text(name)
            .foregroundStyle(Color.textPrimary)
            .font(Font.system(size: nameFontSize))
    }

    private var personDescription: some View {
        HStack {
            Text(role)
                .foregroundStyle(
                    isSelected ? Color.textPrimary : Color.textSecondary
                )
                .font(Font.system(size: descriptionFontSize))
            Image(systemName: "circle.fill")
                .font(.system(size: 3))
                .foregroundStyle(
                    isSelected ? Color.textPrimary : Color.textSecondary
                )
            Text(location)
                .foregroundStyle(
                    isSelected ? Color.textPrimary : Color.textSecondary
                )
                .font(Font.system(size: descriptionFontSize))
        }
    }
}

#Preview {
    VStack {
        FreakCard(
            name: "Ana Bogdan",
            role: "Frontend",
            location: "Sibiu",
            avatarColor: "avatar1",
            isSelected: false
        )
        FreakCard(
            name: "Marius Cîmpean",
            role: "Backend",
            location: "Sibiu",
            avatarColor: "avatar2",
            isSelected: true
        )
    }
    .padding()
    .background(Color.bgBase)
}
