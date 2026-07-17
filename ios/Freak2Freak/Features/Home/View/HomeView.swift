import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    
    let headerPadding: CGFloat = 60
    let cardsTopPadding: CGFloat = 23
    
    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HeaderProfileView(userName: "Andrei", userInitials: "AP")
                    .padding(.top, Padding.sm2)

                RecievedGivenSegment()
                    .padding(.top, Padding.xxl)

                ScrollView {
                    VStack(spacing: Padding.lg) {
                        HomeFeedbackCard(
                            userName: "Mihai",
                            userInitials: "MI",
                            timeAgo: "2 hours ago",
                            message:
                                "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
                            badgeText: "KUDOS"
                        )

                        HomeFeedbackCard(
                            userName: "Raluca",
                            userInitials: "RD",
                            timeAgo: "Yesterday",
                            message:
                                "Try to speak up earlier when the client scope changes.",
                            badgeText: "Grow"
                        )
                    }
                    .padding(.top, cardsTopPadding)
                }
                .frame(maxHeight: .infinity)

                BottomNavComponents()
            }
        }
    }
}

#Preview {
    let previewRouter = Router()

    HomeView()
        .environment(previewRouter)
}
