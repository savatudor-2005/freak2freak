import SwiftUI

struct AvatarView: View {
    let initials: String
    let color: Color
    var size: CGFloat = 48
    
    var body: some View {
        Text(initials)
            .font(.system(size: size * 0.3125))
            .fontWeight(.bold)
            .foregroundColor(Color.bgBase)
            .frame(width: size, height: size)
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            
    }
}

#Preview {
    HStack {
        AvatarView(initials: "AP", color: Color.avatar6)
    }
}
