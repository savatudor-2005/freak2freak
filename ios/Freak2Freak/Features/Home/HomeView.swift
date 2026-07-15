import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()

    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
            } else if let greeting = viewModel.greeting {
                Text(greeting)
                    .font(.inter(.medium, size: 40))              
                    .foregroundStyle(Color.accentColor)
            } else if let error = viewModel.error {
                Text(error.localizedDescription)
                    .font(.body())
            }
        }
        .padding(Padding.md)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    HomeView()
}
