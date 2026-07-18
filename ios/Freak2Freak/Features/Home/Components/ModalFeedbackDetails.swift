import SwiftUI

struct ModalFeedbackDetails: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let badgeText: String
    let typeOfCard: String

    let frameWidth: CGFloat = 50
    let frameHeight: CGFloat = 50
    let badgeSpacing: CGFloat = 71
    let padding: CGFloat = 28
    let dividerHeight: CGFloat = 1

    var body: some View {
        ZStack {
            Color.bgBase

            VStack(alignment: .leading) {
                HStack {
                    iconUserInitials

                    authorDetailsStack
                        .padding(.leading, Padding.lg)

                    feedbackBadge
                }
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

    private var iconUserInitials: some View {
        Text(userInitials)
            .font(.spacegrotesk(.bold, size: 18))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: frameWidth, height: frameHeight)
            .background(Color.avatar1)
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
            .padding(.top, Padding.lg)
            .padding(.leading, Padding.lg2)
    }

    private var authorDetailsStack: some View {
        VStack(alignment: .leading, spacing: Padding.xs) {
            Text(userName)
                .font(.inter(.semibold, 17))
                .fontWeight(.semibold)
                .foregroundColor(Color.textPrimary)
                .padding(.top, Padding.lg)

            HStack {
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

    private var feedbackBadge: some View {
        Text(badgeText)
            .font(.interLabel)
            .foregroundColor(
                badgeText == "KUDOS" ? .textPrimary : .textSecondary
            )
            .padding(.horizontal, Padding.md)
            .padding(.vertical, Padding.xs2)
            .background(
                badgeText == "KUDOS" ? Color.accentDefault : Color.bgSurface
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
            .multilineTextAlignment(.center)
            .padding(.top, Padding.lg2)
            .padding(.leading, badgeSpacing)
    }

    private var feedbackBody: some View {
        Text(message)
            .font(.inter(.regular, 16))
            .foregroundStyle(Color.textPrimary)
            .padding(.leading, Padding.xl)
    }
}

#Preview {
    ModalFeedbackDetails(
        userName: "Mihai",
        userInitials: "MI",
        timeAgo: "2 hours ago",
        message: "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
        badgeText: "KUDOS",
        typeOfCard: "Received"
    )
}
