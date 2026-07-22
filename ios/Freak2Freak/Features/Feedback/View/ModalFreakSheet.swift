import SwiftUI

struct ModalFreakSheet: View {
    @Bindable var viewModel: NewFeedbackViewModel
    var onSend: () -> Void

    @State private var currentDetent: PresentationDetent = .fraction(0.8)

    var body: some View {
        ZStack {
            Color.bgBase
                .ignoresSafeArea()

            if viewModel.step == .newFeedback {
                ModalNewFeedback(
                    viewModel: viewModel,
                    onBack: {
                        withAnimation(.easeInOut) {
                            viewModel.step = .pickFreak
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
                            if viewModel.isLoading {
                                ProgressView("Loading freaks...")
                                    .frame(
                                        maxWidth: .infinity,
                                        maxHeight: .infinity
                                    )
                            } else if let error = viewModel.errorMessage {
                                Text(error).foregroundColor(.red)
                                    .frame(
                                        maxWidth: .infinity,
                                        maxHeight: .infinity
                                    )
                            } else {
                                ScrollView {
                                    VStack {
                                        ForEach(
                                            viewModel.filteredFreaks,
                                            id: \.id
                                        ) { freak in
                                            FreakCard(
                                                name: freak.fullName,
                                                role: freak.team,
                                                location: freak.location,
                                                avatarColor: freak.avatarColor,
                                                isSelected: viewModel
                                                    .selectedFreak?.id
                                                    == freak.id
                                            )
                                            .id(freak.id)
                                            .onTapGesture {
                                                withAnimation(.easeInOut) {
                                                    viewModel.selectedFreak =
                                                        freak
                                                    proxy.scrollTo(
                                                        freak.id,
                                                        anchor: .center
                                                    )
                                                }
                                            }
                                        }
                                    }
                                    .padding(
                                        .bottom,
                                        viewModel.selectedFreak == nil
                                            ? Padding.lg : 120
                                    )
                                }
                            }
                        }

                        if let selected = viewModel.selectedFreak {
                            PrimaryButton(
                                label: "Continue with \(selected.fullName)",
                                systemImage: "arrow.right"
                            ) {
                                withAnimation(.easeInOut) {
                                    viewModel.step = .newFeedback
                                }
                            }
                            .padding(.bottom, Padding.xxxl)
                        }
                    }
                }
                .padding(.horizontal, Padding.xl2)
                Spacer()
            }
        }
        .presentationDetents(
            [.fraction(0.8), .large],
            selection: $currentDetent
        )
        .presentationDragIndicator(.visible)
        .task {
            await viewModel.loadFreaks()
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
            text: $viewModel.searchText,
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

                Text("\(viewModel.filteredFreaks.count)")
                    .font(.inter(.semibold, 12))
            }
            .foregroundStyle(Color.textMuted)
            .padding(.leading, Padding.xl2)
            .padding(.top, Padding.xl2)
        }
    }
}

#Preview {
    ModalFreakSheet(
        viewModel: NewFeedbackViewModel(),
        onSend: {}
    )
}
