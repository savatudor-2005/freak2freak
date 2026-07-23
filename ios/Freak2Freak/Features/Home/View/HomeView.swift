import SwiftUI

struct HomeView: View {
    var viewModel: HomeViewModel
    @Binding var selectedFilter: Feedback.DirectionType
    @State private var selectedItem: Feedback?

    let cardsTopPadding: CGFloat = 23

    private var displayedItems: [Feedback] {
        selectedFilter == .received ? viewModel.received : viewModel.given
    }

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            VStack(spacing: Padding.none) {
                HeaderProfileView(
                    userName: viewModel.user?.firstName ?? "",
                    userInitials: viewModel.user?.initials ?? "",
                    avatarColor: viewModel.user?.avatarColor ?? "avatar1"
                )
                    .padding(.top, Padding.sm2)

                ReceivedGivenSegment(selected: $selectedFilter)
                    .padding(.top, Padding.xxl)

                ScrollView {
                    VStack(spacing: Padding.lg) {
                        ForEach(displayedItems) { item in
                            HomeFeedbackCard(
                                userName: selectedFilter == .received
                                    ? item.author.fullName
                                    : item.recipient.fullName,
                                userInitials: selectedFilter == .received
                                    ? item.author.initials
                                    : item.recipient.initials,
                                timeAgo: item.createdAt.formatted(
                                    .relative(presentation: .named)
                                ),
                                message: item.message,
                                kind: item.type,
                                typeOfCard: selectedFilter.rawValue.capitalized,
                                avatarColor: selectedFilter == .received ? item.author.avatarColor : item.recipient.avatarColor, onReadMore: { openDetails(for: item) }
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
                userName: selectedFilter == .received
                    ? item.author.fullName : item.recipient.fullName,
                userInitials: selectedFilter == .received
                    ? item.author.initials : item.recipient.initials,
                timeAgo: item.createdAt.formatted(
                    .relative(presentation: .named)
                ),
                message: item.message,
                kind: item.type,
                typeOfCard: selectedFilter.rawValue.capitalized,
                avatarColor: selectedFilter == .received ? item.author.avatarColor : item.recipient.avatarColor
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

    HomeView(viewModel: mockViewModel, selectedFilter: .constant(.received))
        .environment(previewRouter)
}
