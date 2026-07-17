import SwiftUI

struct FreakDrawer: View {
    @State private var search: String = ""
    @State private var numberofFreaks: Int = 6
    @State private var nameSelected: String = "name"

    let textAreaMaxWidth: CGFloat = 326

    var body: some View {
        ZStack {
            Color.bgBase

            VStack(alignment: .leading) {
                title

                VStack {
                    searchBar
                }
                .background(.bgSurface)
                .cornerRadius(Radius.card)
                .padding(.horizontal, Padding.xl)

                VStack {
                    HStack {
                        Text("ALL FREAKS")
                            .font(.inter(.semibold, size: 12))

                        Image(systemName: "circle.fill")
                            .font(.system(size: 3))

                        Text("\(numberofFreaks)")
                            .font(.inter(.semibold, size: 12))
                    }
                    .foregroundStyle(Color.textMuted)
                    .padding(.leading, Padding.xl2)
                    .padding(.top, Padding.xl2)
                }

                ZStack(alignment: .bottom) {
                    ScrollView {
                        VStack {
                            ForEach((1...6), id: \.self) { _ in
                                SearchCard()
                            }
                        }
                        .padding(.bottom, 80)
                    }

                    buttonSelect
                        .padding(.bottom, Padding.xxxl)
                }
                .padding(.leading, Padding.xl2)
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

    private var buttonSelect: some View {
        Button(action: {
            //Future implementation
        }) {
            Text("Continue with \(nameSelected)")
            Image(systemName: "arrow.right")
                .padding(.leading, Padding.sm)
        }
        .foregroundColor(.white)
        .frame(maxWidth: textAreaMaxWidth)
        .padding(.vertical, Padding.lg2)
        .padding(.leading, Padding.lg2)
        .background(
            RoundedRectangle(cornerRadius: Radius.card)
                .fill(Color.accentDefault)
        )
        .font(.body).fontWeight(.bold)
    }
}

#Preview {
    FreakDrawer()
        .background(.bgBase)
}
