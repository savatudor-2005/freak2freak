import SwiftUI

struct HomeFeedbackCard: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let kind: FeedbackKind
    let typeOfCard: String
    let avatarColor: String
    var onReadMore: () -> Void = {}

    private var isTruncated: Bool {
        message.count > 85
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.md) {
            HStack(alignment: .center, spacing: Padding.md) {
                AvatarView(initials: userInitials, color: Color(hex: avatarColor))

                authorDetailsStack

                Spacer()

                FeedbackBadge(kind)
            }

            messageBody

            if isTruncated {
                HStack {
                    Spacer()

                    Button {
                        onReadMore()
                    } label: {
                        readMore
                    }
                }
            }
        }
        .padding(Padding.lg2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.bgSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Radius.card)
                .stroke(Color.divider, lineWidth: 1)
        )
        .padding(.horizontal, Padding.xl2)
    }

    private var readMore: some View {
        Text("Read more")
            .font(.system(size: 13))
            .fontWeight(.medium)
            .foregroundColor(Color.accentDefault)
    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.system(size: 17))
                .fontWeight(.bold)
                .foregroundColor(Color.textPrimary)

            Text(timeAgo)
                .font(.system(size: 13))
                .foregroundColor(Color.textMuted)
        }
    }

    private var messageBody: some View {
        Text(message)
            .font(.system(size: 15))
            .foregroundColor(Color.textSecondary)
            .lineSpacing(3)
            .lineLimit(2)
            .frame(maxWidth: .infinity, alignment: .leading)
            .mask(fadeMask)
    }

    @ViewBuilder
    private var fadeMask: some View {
        if isTruncated {
            LinearGradient(
                stops: [
                    .init(color: .black, location: 0),
                    .init(color: .black, location: 0.55),
                    .init(color: .black.opacity(0.15), location: 1),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        } else {
            Color.black
        }
    }
}

#Preview {
    VStack(spacing: Padding.lg) {
        HomeFeedbackCard(
            userName: "Mihai",
            userInitials: "MI",
            timeAgo: "2 hours ago",
            message:
                "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right.",
            kind: .kudos,
            typeOfCard: "Received",
            avatarColor: "avatar1"
        )

        HomeFeedbackCard(
            userName: "Raluca",
            userInitials: "RD",
            timeAgo: "Yesterday",
            message: "Try to speak up earlier when the client scope changes.",
            kind: .grow,
            typeOfCard: "Given",
            avatarColor: "avatar2"
        )
    }
    .frame(maxHeight: .infinity)
    .background(Color.bgBase)
}
