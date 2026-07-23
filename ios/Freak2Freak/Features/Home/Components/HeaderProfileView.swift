import SwiftUI

struct HeaderProfileView: View {
    let avatarArea: CGFloat = 140
    let frameSize: CGFloat = 48
    let userName: String
    let userInitials: String
    let avatarColor: String
    var body: some View {

        HStack(spacing: Padding.none) {
            VStack(alignment: .leading, spacing: Padding.none) {
                Text(
                    Date(),
                    format:
                        .dateTime.weekday(.wide).month(.abbreviated).day()
                )
                .environment(\.locale, Locale(identifier: "en_US"))
                .font(.system(size: 13))
                .font(.subheadline)
                .foregroundColor(Color.textSecondary)

                Text("Hey \(userName)")
                    .font(.system(size: 28))
                    .fontWeight(.bold)
                    .foregroundColor(Color.textPrimary)
            }
            .padding(.top, Padding.xs)
            .padding(.leading, Padding.xl)
            
            AvatarView(initials: userInitials, color: Color(hex: avatarColor))
            .padding(.leading, avatarArea)
            
        }
        .padding(.trailing, Padding.xxl)
    }
}

#Preview {
    HeaderProfileView(userName: "Andrei", userInitials: "AP", avatarColor: "avatar6")
}
