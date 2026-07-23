import SwiftUI

enum AppTab {
    case home
    case profile
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .home
    @State private var isShowingFeedback = false
    @State private var homeFilter: Feedback.DirectionType = .received
    @State private var viewModel = NewFeedbackViewModel()
    @State private var homeViewModel = HomeViewModel()

    var body: some View {
        VStack(spacing: Padding.none) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            BottomTabView(
                selectedTab: $selectedTab,
                onPlusTapped: { isShowingFeedback = true }
            )
        }
        .background(Color.bgBase.ignoresSafeArea())
        .sheet(isPresented: $isShowingFeedback) {
            ModalFreakSheet(
                viewModel: viewModel,
                onSend: {
                    Task { await viewModel.send() }
                }
            )
        }
        .background {
            FeedbackObserver(
                didSend: viewModel.didSend,
                onSendAcknowledged: {
                    isShowingFeedback = false
                    selectedTab = .home
                    homeFilter = .given
                    Task { @MainActor in
                        viewModel.reset()
                        
                        await homeViewModel.load()
                    }
                }
            )
        }
    }

    @ViewBuilder
    private var content: some View {
        switch selectedTab {
        case .home:
            HomeView(viewModel: homeViewModel, selectedFilter: $homeFilter)
        case .profile:
            ProfileView()
        }
    }
}

private struct FeedbackObserver: View {
    let didSend: Bool
    let onSendAcknowledged: () -> Void

    var body: some View {
        Color.clear
            .frame(width: 0, height: 0)
            .onChange(of: didSend, initial: false) { _, newValue in
                if newValue {
                    onSendAcknowledged()
                }
            }
    }
}

#Preview {
    let previewRouter = Router()

    MainTabView()
        .environment(previewRouter)
}
