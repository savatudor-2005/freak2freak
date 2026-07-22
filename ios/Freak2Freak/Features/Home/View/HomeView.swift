import SwiftUI

struct HomeView: View {
    var viewModel: HomeViewModel
    @Binding var selectedFilter: String
    @State private var selectedItem: Feedback?

    let cardsTopPadding: CGFloat = 23

    private var displayedItems: [Feedback] {
        selectedFilter == "Received" ? viewModel.received : viewModel.given
    }

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HeaderProfileView(userName: viewModel.user?.fullName ?? "",
                                  userInitials: viewModel.user?.initials ?? ""
                )
                    .padding(.top, Padding.sm2)

                RecievedGivenSegment(selected: $selectedFilter)
                    .padding(.top, Padding.xxl)

                ScrollView {
                    VStack(spacing: Padding.lg) {
                        ForEach(displayedItems) { item in
                            HomeFeedbackCard(
                                userName: selectedFilter == "Received"
                                    ? item.author.fullName
                                    : item.recipient.fullName,
                                userInitials: selectedFilter == "Received"
                                    ? item.author.initials
                                    : item.recipient.initials,
                                timeAgo: item.createdAt.formatted(
                                    .relative(presentation: .named)
                                ),
                                message: item.message,
                                badgeText: item.type.uppercased(),
                                typeOfCard: selectedFilter,
                                onReadMore: { openDetails(for: item) }
                            )
                            .onTapGesture { openDetails(for: item) }
                        }
                    }
                    .padding(.top, cardsTopPadding)
                }
                .frame(maxHeight: .infinity)
                .refreshable {
                    await viewModel.load()
                }
            }
        }
        .task {
            await viewModel.load()
        }
        .sheet(item: $selectedItem) { item in
            ModalFeedbackDetails(
                userName: selectedFilter == "Received"
                    ? item.author.fullName : item.recipient.fullName,
                userInitials: selectedFilter == "Received"
                    ? item.author.initials : item.recipient.initials,
                timeAgo: item.createdAt.formatted(
                    .relative(presentation: .named)
                ),
                message: item.message,
                badgeText: item.type.uppercased(),
                typeOfCard: selectedFilter
            )
            .presentationDetents([.fraction(0.75), .large])
            .presentationDragIndicator(.visible)
        }
    }

    private func openDetails(for item: Feedback) {
        selectedItem = item
    }
}
#Preview {
    let previewRouter = Router()
    
    let mockViewModel: HomeViewModel = {
        let vm = HomeViewModel()
        vm.user = User(
            id: "1",
            fullName: "Andrei",
            initials: "AP",
            email: "andrei@agilefreaks.com",
            team: "Backend",
            location: "Sibiu",
            avatarColor: "blue"
        )
        return vm
    }()

    HomeView(viewModel: mockViewModel, selectedFilter: .constant("Received"))
        .environment(previewRouter)
}
