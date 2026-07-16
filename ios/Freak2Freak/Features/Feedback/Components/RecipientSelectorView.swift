import SwiftUI

struct RecipientSelectorView: View {
    let selectedInitials: String = "MC"
    let selectedName: String = "Marius Cimpean"
    let frameSize: CGFloat = 36

    var body: some View {
        VStack(alignment: .leading, spacing: Padding.sm) {
            textFor
            
            HStack(alignment: .center, spacing: Padding.md) {
                textSelectedInitials
                
                textSelectedName
                
                Spacer() 
            }
            .padding(Padding.md)
            .background(Color.bgSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .padding(.leading, Padding.xxl)
            .padding(.trailing, Padding.xxl)
        }
    }
    
    private var textFor: some View {
        Text("FOR")
            .font(.inter(.semibold,size: 12))
            .foregroundColor(Color.textMuted)
            .padding(.leading, Padding.xl)
    }
    
    private var textSelectedInitials: some View {
        Text(selectedInitials)
            .font(.spacegrotesk(.bold,size: 12))
            .foregroundColor(Color.bgBase)
            .frame(width: frameSize, height: frameSize)
            .background(Color.avatar5)
            .clipShape(RoundedRectangle(cornerRadius: Radius.avatar))
    }
    
    private var textSelectedName: some View {
        Text(selectedName)
            .font(.inter(.medium,size: 15))
            .foregroundColor(Color.textPrimary)
    }
}

#Preview {
    RecipientSelectorView()
}
