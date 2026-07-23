import SwiftUI

struct ProfileView: View {
    @State private var viewModel = ProfileViewModel()
    
    var body: some View {
        VStack(spacing: Padding.none) {
            if viewModel.isLoading && viewModel.profile == nil {
                ProgressView("Profile is Loading...")
                    .padding(.top, Padding.xl)
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding(.top, Padding.xl)
            } else if let currentProfile = viewModel.profile {
                ProfileCard(
                    userInitials: currentProfile.user.initials,
                    userName: currentProfile.user.fullName,
                    userDetails: "\(currentProfile.user.team) · \(currentProfile.user.location)",
                    receivedCount: "\(currentProfile.stats.received)",
                    givenCount: "\(currentProfile.stats.given)",
                    thisWeekCount: "\(currentProfile.stats.thisWeek)",
                    avatarColor: currentProfile.user.avatarColor
                )
                .padding(.horizontal, Padding.xl2)
                .padding(.top, Padding.xl)
            }
            
            Spacer()

            LogoutButtonView()
                .padding(.horizontal, Padding.xl2)
                .padding(.bottom, Padding.lg)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgBase.ignoresSafeArea())
        
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    let previewRouter = Router()

    ProfileView()
        .environment(previewRouter)
}
