import SwiftUI

struct FeedbackCard: View {
    let userName: String
    let userInitials: String
    let timeAgo: String
    let message: String
    let badgeText: String
    let frameSize: CGFloat = 36
    
    @State private var isExpanded = false
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: Radius.card)
                .foregroundStyle(.accent)
                .frame(maxWidth: .infinity, maxHeight: 120)
            
            VStack(alignment: .leading, spacing: 12) {
               
                    HStack(alignment: .top, spacing: Padding.md) {
                        Text(userInitials)
                            .font(.system(size: 12))
                            .fontWeight(.bold)
                            .foregroundColor(Color.bgBase)
                            .frame(width: frameSize, height: frameSize)
                            .background(Color.avatar1)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
                            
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
                        
                        Spacer()
                        
                        Text(badgeText)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(badgeText == "KUDOS" ? .textPrimary : .textSecondary)
                            .padding(.horizontal, Padding.md)
                            .padding(.vertical, Padding.xs2)
                            .background(badgeText == "KUDOS" ? Color.accentDefault : Color.bgSurface)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
                            .multilineTextAlignment(.center)
                            .padding(.trailing, Padding.xxxl)
                    }
                Text(isExpanded || message.count <= 89 ? message : ("\(message.prefix(89))"))
                        .font(.system(size: 14))
                        .foregroundColor(Color.textSecondary)
                        .lineSpacing(4)
                        .padding(.trailing, Padding.xxxl)
                
                    
            }
            .padding(.leading, Padding.xxxl)
            
        }
    }
}

#Preview {
    FeedbackCard(
        userName: "Mihai",
        userInitials: "MI",
        timeAgo: "2 hours ago",
        message: "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
        badgeText: "KUDOS"
        
    )
}
