import SwiftUI

struct ProfileCard: View {
    let userInitials: String
    let userName: String
    let userDetails: String
    let receivedCount: String
    let givenCount: String
    let thisWeekCount: String
    let avatarColor: String
    let frameSize: CGFloat = 64
    let numberLeading: CGFloat = 19

    var body: some View {
        VStack(spacing: Padding.xl) {
            HStack(spacing: Padding.lg2) {
                iconUserInitials

                authorDetailsStack

                Spacer()
            }

            HStack(spacing: Padding.sm) {
                counterSection(counter: receivedCount, text: "received")

                counterSection(counter: givenCount, text: "given")

                counterSection(counter: thisWeekCount, text: "this week")
            }
        }
        .padding(Padding.xl)
        .background(Color.bgSurface)
        .clipShape(RoundedRectangle(cornerRadius: Radius.card))
    }

    private var iconUserInitials: some View {
        Text(userInitials)
            .font(.spacegrotesk(.bold, size: 20))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: frameSize, height: frameSize)
            .background(Color(hex: avatarColor))
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .rotationEffect(.degrees(4))
    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.spacegrotesk(.bold, size: 22))
                .fontWeight(.bold)
                .foregroundColor(Color.textPrimary)

            Text(userDetails)
                .font(.inter(.regular, 13))
                .fontWeight(.regular)
                .foregroundColor(Color.textSecondary)
        }
    }

    private func counterSection(counter: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(counter)
                .font(.spacegrotesk(.bold, size: 26))
                .fontWeight(.bold)
                .foregroundColor(
                    counter == receivedCount
                        ? Color.accentDefault : Color.textPrimary
                )

            Text(text)
                .font(.inter(.regular, 11))
                .fontWeight(.regular)
                .foregroundColor(Color.textMuted)
        }
        .padding(.leading, Padding.md)
        .padding(.bottom, Padding.md)
        .frame(width: 90, height: 80, alignment: .bottomLeading)
        .background(Color.bgBase)
        .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
    }
}

#Preview {
    ProfileCard(
        userInitials: "AP",
        userName: "Andrei Popescu",
        userDetails: "Ruby team · Sibiu",
        receivedCount: "12",
        givenCount: "9",
        thisWeekCount: "4",
        avatarColor: "avatar6"
    )
}
