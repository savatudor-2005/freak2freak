import SwiftUI

struct FreakDrawer: View {
    @State private var search: String = ""
    
    var body: some View {
        ZStack {
            Color.bgBase
            
            VStack(alignment: .leading) {
                title

                VStack{
                    searchBar
                }
                .background(.bgSurface)
                .cornerRadius(Radius.card)
                .padding(.horizontal, Padding.xl)
                
                VStack{
                    //TODO: Future list
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    private var title: some View {
        Text("Pick a freak")
            .font(Font.system(size: 30)).fontWeight(.bold)
            .foregroundStyle(Color.textPrimary)
            .padding(.leading, Padding.lg2)
            .padding(.bottom, Padding.md)
            .padding(.top, Padding.lg2)
    }

    private var searchBar: some View {
        TextField(
            "",
            text: $search,
            prompt: Text("Search by name or team").foregroundStyle(
                Color.textMuted
            )
        )
        .safeAreaInset(edge: .leading) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.textMuted)
        }
        .foregroundStyle(Color.textPrimary)
        .frame(height: 50)
        .padding(.leading, Padding.xl)
    }
}

#Preview {
    FreakDrawer()
        .background(.bgBase)
}
