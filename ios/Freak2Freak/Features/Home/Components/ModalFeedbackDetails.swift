import SwiftUI

struct ModalFeedbackDetails: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let kind: FeedbackKind
    let typeOfCard: String

    let frameWidth: CGFloat = 50
    let frameHeight: CGFloat = 50
    let padding: CGFloat = 28
    let dividerHeight: CGFloat = 1

    private var isKudos: Bool {
        kind == .kudos
    }

    var body: some View {
        ZStack {
            Color.bgBase

            VStack(alignment: .leading) {
                HStack(alignment: .center, spacing: Padding.md) {
                    iconUserInitials

                    authorDetailsStack

                    Spacer()

                    feedbackBadge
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

    private var iconUserInitials: some View {
        Text(userInitials)
            .font(.spacegrotesk(.bold, size: 18))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: frameWidth, height: frameHeight)
            .background(Color.avatar1)
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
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

    private var feedbackBadge: some View {
        Text(kind.displayName.uppercased())
            .font(.interLabel)
            .foregroundColor(
                isKudos ? .textPrimary : .textSecondary
            )
            .padding(.horizontal, Padding.md)
            .padding(.vertical, Padding.xs2)
            .background(
                isKudos ? Color.accentDefault : Color.bgSurface
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
            .multilineTextAlignment(.center)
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
        typeOfCard: "Received"
    )
}
