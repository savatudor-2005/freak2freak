import SwiftUI

struct SearchCard: View {
    @State private var avatarColorName: String =
        "avatar\(Int.random(in: 1...10))"

    let nameFontSize: CGFloat = 20
    let descriptionFontSize: CGFloat = 15
    let frameSize: CGFloat = 55
    let itemsWidth: CGFloat = 320
    let cardWidth: CGFloat = 350
    let nameWidth: CGFloat = 75

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                avatar

                VStack {
                    personName
                        .padding(.trailing, nameWidth)
                    personDescription
                }
            }
            .frame(maxWidth: itemsWidth, alignment: .leading)
        }
        .frame(width: cardWidth)
        .padding(.vertical, Padding.sm2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.bgSurface)
        )
    }

    private var avatar: some View {
        Text("IT")
            .font(Font.system(size: nameFontSize))
            .frame(width: frameSize, height: frameSize)
            .background(Color(avatarColorName))
            .cornerRadius(Radius.avatar)

    }

    private var personName: some View {
        Text("Test")
            .foregroundStyle(Color.textPrimary)
            .font(Font.system(size: nameFontSize))
    }

    private var personDescription: some View {
        HStack {
            Text("Role")
                .foregroundStyle(Color.textSecondary)
                .font(Font.system(size: descriptionFontSize))

            Image(systemName: "circle.fill")
                .font(.system(size: 3))
                .foregroundStyle(Color.textSecondary)

            Text("Location")
                .foregroundStyle(Color.textSecondary)
                .font(Font.system(size: descriptionFontSize))
        }

    }
}

#Preview {
    SearchCard()
}
