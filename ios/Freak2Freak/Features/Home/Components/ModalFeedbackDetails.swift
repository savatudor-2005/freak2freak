import SwiftUI

struct ModalFeedbackDetails: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let kind: FeedbackKind
    let typeOfCard: String
    let avatarColor: String
    
    let padding: CGFloat = 28
    let dividerHeight: CGFloat = 1

    var body: some View {
        ZStack {
            Color.bgBase

            VStack(alignment: .leading) {
                HStack(alignment: .center, spacing: Padding.md) {
                    AvatarView(initials: userInitials, color: Color(hex: avatarColor), size: 50)
                    
                    authorDetailsStack

                    Spacer()

                    FeedbackBadge(kind)
                }
                .padding(.horizontal, Padding.lg2)
                .padding(.top, Padding.xxxl2)

                Divider()
                    .frame(height: dividerHeight)
                    .background(.divider)
                    .padding(.horizontal, Padding.xl)
                    .padding(.vertical, Padding.xl)

                feedbackBody

                Spacer(minLength: .infinity)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .ignoresSafeArea()
    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.inter(.semibold, 17))
                .fontWeight(.semibold)
                .foregroundColor(Color.textPrimary)

            HStack(spacing: Padding.xs) {
                Text(timeAgo)
                    .font(.inter(.regular, 13))
                    .foregroundColor(Color.textMuted)

                Image(systemName: "circle.fill")
                    .font(.system(size: 4))
                    .foregroundStyle(Color.textMuted)

                Text(typeOfCard)
                    .font(.inter(.regular, 13))
                    .foregroundColor(Color.textMuted)
            }
        }
    }

    private var feedbackBody: some View {
        Text(message)
            .font(.inter(.regular, 16))
            .foregroundStyle(Color.textPrimary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Padding.xl)
    }
}

#Preview {
    ModalFeedbackDetails(
        userName: "Mihai",
        userInitials: "MI",
        timeAgo: "2 hours ago",
        message: "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
        kind: .kudos,
        typeOfCard: "Received",
        avatarColor: "avatar1"
    )
}
