import SwiftUI

struct ProfileView: View {
    var body: some View {
        
        VStack(spacing: Padding.none) {
            ProfileCard(
                userInitials: "AP",
                userName: "Andrei Popescu",
                userDetails: "Ruby team · Sibiu",
                receivedCount: "12",
                givenCount: "9",
                thisWeekCount: "4"
            )
            .padding(.horizontal, Padding.xl2)
            .padding(.top, Padding.xl)
            
            Spacer()
            
            VStack(spacing: Padding.none) {
                LogoutButtonView()
                    .padding(.horizontal, Padding.xl2)
                    .padding(.bottom, Padding.lg)
                
                BottomTabView()
            }
        }
        .ignoresSafeArea(.all, edges: .bottom)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgBase.ignoresSafeArea())
    }
}

#Preview {
    ProfileView()
}
