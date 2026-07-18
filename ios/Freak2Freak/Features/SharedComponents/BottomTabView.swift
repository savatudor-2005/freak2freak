import SwiftUI

struct BottomTabView: View {
    @Binding var selectedTab: AppTab

    let componentSpacing: CGFloat = 76
    let buttonSize: CGFloat = 64
    let plusSize: CGFloat = 20
    let onPlusTapped: () -> Void

    private var isOnProfile: Bool {
        selectedTab == .profile
    }

    var body: some View {
        VStack {
            Spacer()

            HStack {
                Button {
                    selectedTab = .home
                } label: {
                    homeImage
                }
                .padding(.trailing, componentSpacing)
                .foregroundStyle(isOnProfile ? Color.textMuted : Color.accentDefault)

                Button {
                    onPlusTapped()
                } label: {
                    plusImage
                }
                .frame(width: buttonSize, height: buttonSize)
                .background(.accentDefault)
                .cornerRadius(Radius.card)
                .padding(.bottom, Padding.xl)
                .rotationEffect(.degrees(6))

                Button {
                    selectedTab = .profile
                } label: {
                    profileImage
                }
                .padding(.leading, componentSpacing)
                .foregroundStyle(isOnProfile ? Color.accentDefault : Color.textMuted)
            }
        }
        .frame(height: 100)
    }

    private var profileImage: some View {
        Image(systemName: "person")
            .resizable()
            .scaledToFill()
            .frame(width: Padding.xl, height: Padding.xl)
    }

    private var plusImage: some View {
        Image(systemName: "plus")
            .resizable()
            .frame(width: plusSize, height: plusSize)
            .foregroundStyle(Color.textPrimary)
    }

    private var homeImage: some View {
        Image(systemName: "house")
            .resizable()
            .scaledToFill()
            .frame(width: Padding.xl, height: Padding.xl)
    }
}

#Preview {
    BottomTabView(selectedTab: .constant(.home), onPlusTapped: {})
}
