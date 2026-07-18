import SwiftUI

struct ModalFreakSheet: View {
    var onSend: () -> Void

    @State private var search: String = ""
    @State private var nameSelected: String? = nil
    @State private var showFeedback: Bool = false
    @State private var currentDetent: PresentationDetent = .fraction(0.8)

    private let freaks = [
        (name: "Mihai Ionescu", role: "Ruby", location: "Sibiu"),
        (name: "Raluca Dumitru", role: "Frontend", location: "Cluj"),
        (name: "Andrei Popescu", role: "Ruby", location: "Sibiu"),
        (name: "Elena Vasilescu", role: "Backend", location: "Bucharest"),
        (name: "Cristian Marin", role: "Design", location: "Sibiu"),
        (name: "Ioana Stan", role: "QA", location: "Cluj"),
    ]

    private var filteredFreaks: [(name: String, role: String, location: String)]
    {
        if search.isEmpty {
            return freaks
        }
        return freaks.filter {
            $0.name.localizedCaseInsensitiveContains(search)
                || $0.role.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            if showFeedback {

                ModalNewFeedback(
                    recipientName: nameSelected,
                    onBack: {
                        withAnimation(.easeInOut) {
                            showFeedback = false
                        }
                    },
                    onSend: onSend
                )
                .transition(.move(edge: .trailing).combined(with: .opacity))
            } else {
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
                        ScrollViewReader { proxy in
                            ScrollView {
                                VStack {
                                    ForEach(filteredFreaks, id: \.name) {
                                        freak in
                                        FreakCard(
                                            name: freak.name,
                                            role: freak.role,
                                            location: freak.location,
                                            isSelected: nameSelected
                                                == freak.name
                                        )
                                        .id(freak.name)
                                        .onTapGesture {
                                            withAnimation(.easeInOut) {
                                                nameSelected = freak.name
                                                proxy.scrollTo(
                                                    freak.name,
                                                    anchor: .center
                                                )
                                            }
                                        }
                                    }
                                }
                                .padding(
                                    .bottom,
                                    nameSelected == nil ? Padding.lg : 120
                                )
                            }
                        }

                        if let selected = nameSelected {
                            PrimaryButton(
                                label: "Continue with \(selected)",
                                systemImage: "arrow.right"
                            ) {
                                withAnimation(.easeInOut) {
                                    showFeedback = true
                                }
                            }
                            .padding(.bottom, Padding.xxxl)
                        }
                    }
                    .padding(.horizontal, Padding.xl2)
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .transition(.move(edge: .leading).combined(with: .opacity))
            }
        }
        .presentationDetents(
            [.fraction(0.8), .large],
            selection: $currentDetent
        )
        .presentationDragIndicator(.visible)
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

                Text("\(filteredFreaks.count)")
                    .font(.inter(.semibold, 12))
            }
            .foregroundStyle(Color.textMuted)
            .padding(.leading, Padding.xl2)
            .padding(.top, Padding.xl2)
        }
    }
}
