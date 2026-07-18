import SwiftUI

enum AppTab {
    case home
    case profile
}

/// Shell that keeps the `BottomTabView` fixed in place and only swaps the
/// content above it when switching tabs, so the tab bar never moves.
struct MainTabView: View {
    @State private var selectedTab: AppTab = .home
    @State private var isShowingFeedback = false
    @State private var homeFilter: String = "Received"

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
            ModalFreakSheet(onSend: {
                isShowingFeedback = false
                selectedTab = .home
                homeFilter = "Given"
            })
        }
    }

    @ViewBuilder
    private var content: some View {
        switch selectedTab {
        case .home:
            HomeView(selectedFilter: $homeFilter)
        case .profile:
            ProfileView()
        }
    }
}

#Preview {
    let previewRouter = Router()

    MainTabView()
        .environment(previewRouter)
}
