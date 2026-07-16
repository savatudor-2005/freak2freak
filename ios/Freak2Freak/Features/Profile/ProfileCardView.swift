import SwiftUI

struct ProfileCard: View {
    let userInitials: String
    let userName: String
    let userDetails: String
    let receivedCount: String
    let givenCount: String
    let thisWeekCount: String
    
    let frameSize: CGFloat = 64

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
        //.padding(.horizontal, Padding.xl2)
    }

    private var iconUserInitials: some View {
        Text(userInitials)
            .font(.system(size: 20))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: frameSize, height: frameSize)
            .background(Color.avatar6)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.system(size: 22))
                .fontWeight(.bold)
                .foregroundColor(Color.textPrimary)

            Text(userDetails)
                .font(.system(size: 13))
                .fontWeight(.regular)
                .foregroundColor(Color.textSecondary)
        }
    }

    func counterSection(counter: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(counter)
                .font(.system(size: 26))
                .fontWeight(.bold)
                .foregroundColor(counter == receivedCount ? Color.accentDefault : Color.textPrimary)

            Text(text)
                .font(.system(size: 11))
                .fontWeight(.regular)
                .foregroundColor(Color.textMuted)
        }
        .padding(.vertical, Padding.md)
        .padding(.horizontal, Padding.md)
        .frame(maxHeight: .infinity, alignment: .leading)
        .frame(width: 90, height: 80)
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
        thisWeekCount: "4"
    )
}
