import SwiftUI

struct AvatarView: View {
    let initials: String
    let color: Color
    var size: CGFloat = 12
    
    var body: some View {
        ZStack(alignment: .center) {
            Color(color)
                .frame(width: 48, height: 48)
                .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
            
            Text(initials)
                .font(.system(size: 15))
                .fontWeight(.bold)
                .foregroundColor(Color.bgBase)
                .padding(.vertical, Padding.md)
                .padding(.horizontal, Padding.sm2)
        }
    }
}

#Preview {
    HStack {
        AvatarView(initials: "AP", color: Color.avatar6)
    }
}

