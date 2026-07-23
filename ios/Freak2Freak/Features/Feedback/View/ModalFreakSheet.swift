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
                VStack(alignment: .leading, spacing: Padding.none) {
                    title
                        .padding(.leading, Padding.xl2)

                    searchBar
                        .background(.bgSurface)
                        .cornerRadius(Radius.card)
                        .padding(.top, Padding.md)
                        .padding(.horizontal, Padding.xl2)

                    freakScroll
                        .padding(.top, Padding.lg)
                        .padding(.horizontal, Padding.xl2)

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
                                    VStack(spacing: Padding.sm) {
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
                                    .padding(.top, Padding.md)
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
                    .padding(.horizontal, Padding.xl2)
                }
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
            .padding(.top, Padding.lg2)
    }

    private var searchBar: some View {
        HStack(spacing: Padding.sm) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.textMuted)

            TextField(
                "",
                text: $viewModel.searchText,
                prompt: Text("Search by name or team").foregroundStyle(
                    Color.textMuted
                )
            )
            .foregroundStyle(Color.textPrimary)
        }
        .padding(.horizontal, Padding.md)
        .frame(height: 54)
        .frame(maxWidth: .infinity)
    }

    private var freakScroll: some View {
        HStack {
            Text("ALL FREAKS")
                .font(.inter(.semibold, 12))

            Image(systemName: "circle.fill")
                .font(.system(size: 3))

            Text("\(viewModel.filteredFreaks.count)")
                .font(.inter(.semibold, 12))
        }
        .foregroundStyle(Color.textMuted)
    }
}

#Preview {
    ModalFreakSheet(
        viewModel: NewFeedbackViewModel(),
        onSend: {}
    )
}
