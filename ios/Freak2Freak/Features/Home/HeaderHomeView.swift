import SwiftUI

struct HeaderHomeView: View {
    let avatarArea: CGFloat = 140
    let frameSize: CGFloat = 48
    let userName: String
    let userInitials: String
    
    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()
            
            VStack() {
                HStack() {
                    VStack(alignment: .leading, spacing: Padding.xs) {
                        Text(Date(), format:
                            .dateTime.weekday(.wide).month(.abbreviated).day())
                            .environment(\.locale, Locale(identifier: "en_US"))
                            .font(.system(size: 13))
                            .font(.subheadline)
                            .foregroundColor(Color.textSecondary)
                        
                        Text("Hey \(userName)")
                            .font(.system(size: 28))
                            .fontWeight(.bold)
                            .foregroundColor(Color.textPrimary)
                    }
                    .padding(.top, Padding.xs)
                    .padding(.leading, Padding.xl)
                    
                    Spacer()
                    
                    Text(userInitials)
                        .font(.system(size: 15))
                        .fontWeight(.bold)
                        .foregroundColor(Color.bgBase)
                        .frame(width: frameSize, height: frameSize)
                        .background(Color.avatar6)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.card))
                        .padding(.leading , avatarArea)
                }
                .padding(.trailing, Padding.xxl)
                
                Spacer()
            }
        }
    }
}

#Preview {
    HeaderHomeView(userName: "Andrei", userInitials: "AP")
}
