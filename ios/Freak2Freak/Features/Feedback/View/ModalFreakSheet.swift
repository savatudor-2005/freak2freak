import SwiftUI

struct ModalFreakSheet: View {
    @State private var search: String = ""
    @State private var numberofFreaks: Int = 6
    @State private var nameSelected: String = "name"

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

                freakScroll

                ZStack(alignment: .bottom) {
                    ScrollView {
                        VStack {
                            ForEach((1...6), id: \.self) { _ in
                                FreakCard()
                            }
                        }
                        .padding(.bottom, 80)
                    }

                    PrimaryButton(label: "Continue with \(nameSelected)", systemImage: "arrow.right") {
                        // Future implementation
                    }
                        .padding(.bottom, Padding.xxxl)
                }
                .padding(.horizontal, Padding.xl2)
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

    private var freakScroll: some View {
        VStack {
            HStack {
                Text("ALL FREAKS")
                    .font(.inter(.semibold, 12))

                Image(systemName: "circle.fill")
                    .font(.system(size: 3))

                Text("\(numberofFreaks)")
                    .font(.inter(.semibold, 12))
            }
            .foregroundStyle(Color.textMuted)
            .padding(.leading, Padding.xl2)
            .padding(.top, Padding.xl2)
        }
    }
}

#Preview {
    ModalFreakSheet()
        .background(.bgBase)
}
