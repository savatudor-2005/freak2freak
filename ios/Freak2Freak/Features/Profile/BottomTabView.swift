import SwiftUI

struct BottomTabView: View {
    @State private var tap = false
    
    let componentSpacing: CGFloat = 76
    let buttonSize: CGFloat = 64
    let plusSize: CGFloat = 20

    var body: some View {
        VStack {
            Spacer()
            
            HStack {
                Button {

                } label: {
                    homeImage
                }
                .padding(.trailing, componentSpacing)
                .foregroundStyle(Color.accentDefault)

                Button {

                } label: {
                    plusImage
                }
                .frame(width: buttonSize, height: buttonSize)
                .background(.accentDefault)
                .cornerRadius(Radius.card)
                .padding(.bottom, Padding.xl)
                .rotationEffect(.degrees(6))

                Button {
                    tap = true
                } label: {
                    profileImage
                }
                .padding(.leading, componentSpacing)
                .foregroundStyle(tap ? Color.accentDefault : Color.textMuted)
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
    BottomTabComponent()
}
