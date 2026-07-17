import SwiftUI

struct HomeFeedbackCard: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let badgeText: String
    let frameSize: CGFloat = 36
    let padding: CGFloat = 28

    @State private var isExpanded = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: Radius.card)
                .foregroundStyle(.bgSurface)
                .frame(maxWidth: .infinity, maxHeight: 140)
                .padding(.trailing, padding)
                .padding(.leading, padding)

                .clipShape(RoundedRectangle(cornerRadius: Radius.card))

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    iconUserInitials

                    authorDetailsStack

                    Spacer()

                    feedbackBadge
                }
                .padding(.top, Padding.lg)

                messageBody

                if message.count > 85 && !isExpanded {
                    HStack {
                        Spacer()

                        Button(action: {
                            isExpanded = true
                        }) {
                            readMore
                        }
                    }
                }
            }
            .padding(.leading, Padding.xxxl)
            .padding(.bottom, Padding.lg)
        }
        .clipShape(RoundedRectangle(cornerRadius: Radius.card))
    }

    private var readMore: some View {
        Text("Read more")
            .font(.system(size: 13))
            .fontWeight(.medium)
            .foregroundColor(Color.accentDefault)
            .padding(.trailing, Padding.xxxl)
    }

    private var iconUserInitials: some View {
        Text(userInitials)
            .font(.system(size: 12))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: frameSize, height: frameSize)
            .background(Color.avatar1)
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))

    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.system(size: 15))
                .fontWeight(.semibold)
                .foregroundColor(Color.textPrimary)

            Text(timeAgo)
                .font(.system(size: 12))
                .foregroundColor(Color.textMuted)
        }
        .padding(.leading, Padding.md)
    }

    private var feedbackBadge: some View {
        Text(badgeText)
            .font(.system(size: 11, weight: .semibold))
            .foregroundColor(
                badgeText == "KUDOS" ? .textPrimary : .textSecondary
            )
            .padding(.horizontal, Padding.md)
            .padding(.vertical, Padding.xs2)
            .background(
                badgeText == "KUDOS" ? Color.accentDefault : Color.bgBadge
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
            .multilineTextAlignment(.center)
            .padding(.trailing, Padding.xxxl)
    }

    private var messageBody: some View {
        Text(message)
            .font(.system(size: 14))
            .foregroundColor(Color.textSecondary)
            .lineSpacing(2)
            .padding(.trailing, Padding.xxxl)
            .lineLimit(isExpanded ? nil : 2)
    }
}

#Preview {
    HomeFeedbackCard(
        userName: "Raluca",
        userInitials: "RD",
        timeAgo: "Yesterday",
        message: "Try to speak up earlier when the client scope changes.",
        badgeText: "Grow"
    )
}
