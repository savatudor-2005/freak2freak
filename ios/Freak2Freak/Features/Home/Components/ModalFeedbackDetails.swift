import SwiftUI

struct ModalFeedbackDetails: View {
    let badgeText: String = "KUDOS"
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
        Text("TT")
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
            Text("TEST")
                .font(.inter(.semibold, 17))
                .fontWeight(.semibold)
                .foregroundColor(Color.textPrimary)
                .padding(.top, Padding.lg)

            HStack {
                Text("2 hours ago")
                    .font(.inter(.regular, 13))
                    .foregroundColor(Color.textMuted)

                Image(systemName: "circle.fill")
                    .font(.system(size: 4))
                    .foregroundStyle(Color.textMuted)

                Text("Received")
                    .font(.inter(.regular,13))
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
        Text("Enter feedback here")
            .font(.inter(.regular, 16))
            .foregroundStyle(Color.textPrimary)
            .padding(.leading, Padding.xl)
    }
}

#Preview {
    ModalFeedbackDetails()
}
