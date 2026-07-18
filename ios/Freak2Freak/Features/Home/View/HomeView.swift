import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @Binding var selectedFilter: String
    @State private var isShowingDetails = false
    @State private var selectedIndex: Int = 0

    let cardsTopPadding: CGFloat = 23

    private let feedbackItems = [
        (
            userName: "Mihai",
            userInitials: "MI",
            timeAgo: "2 hours ago",
            message:
                "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
            badgeText: "KUDOS",
            typeOfCard: "Received"
        ),
        (
            userName: "Raluca",
            userInitials: "RD",
            timeAgo: "Yesterday",
            message: "Try to speak up earlier when the client scope changes.",
            badgeText: "Grow",
            typeOfCard: "Given"
        ),
    ]

    private var filteredItems:
        [(
            userName: String, userInitials: String, timeAgo: String,
            message: String, badgeText: String, typeOfCard: String
        )]
    {
        feedbackItems.filter { $0.typeOfCard == selectedFilter }
    }

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HeaderProfileView(userName: "Andrei", userInitials: "AP")
                    .padding(.top, Padding.sm2)

                RecievedGivenSegment(selected: $selectedFilter)
                    .padding(.top, Padding.xxl)

                ScrollView {
                    VStack(spacing: Padding.lg) {
                        ForEach(Array(filteredItems.enumerated()), id: \.offset)
                        { index, item in
                            HomeFeedbackCard(
                                userName: item.userName,
                                userInitials: item.userInitials,
                                timeAgo: item.timeAgo,
                                message: item.message,
                                badgeText: item.badgeText,
                                typeOfCard: item.typeOfCard,
                                onReadMore: {
                                    selectedIndex = index
                                    isShowingDetails = true
                                }
                            )
                            .onTapGesture {
                                selectedIndex = index
                                isShowingDetails = true
                            }
                        }
                    }
                    .padding(.top, cardsTopPadding)
                }
                .frame(maxHeight: .infinity)
            }
        }
        .sheet(isPresented: $isShowingDetails) {
            let item = filteredItems[selectedIndex]
            ModalFeedbackDetails(
                userName: item.userName,
                userInitials: item.userInitials,
                timeAgo: item.timeAgo,
                message: item.message,
                badgeText: item.badgeText,
                typeOfCard: item.typeOfCard
            )
            .presentationDetents([.fraction(0.75), .large])
            .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    let previewRouter = Router()

    HomeView(selectedFilter: .constant("Received"))
        .environment(previewRouter)
}
