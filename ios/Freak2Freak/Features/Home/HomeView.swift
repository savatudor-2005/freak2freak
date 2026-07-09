import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()

    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
            } else if let greeting = viewModel.greeting {
                Text(greeting)
                    .font(.title())
                    .foregroundStyle(Color.brandPrimary)
            } else if let error = viewModel.error {
                Text(error.localizedDescription)
                    .font(.body())
            }
        }
        .padding(Padding.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    HomeView()
}
