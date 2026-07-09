import SwiftUI

enum RouterDestination: Hashable {
    case home
}

@Observable
@MainActor
final class Router {
    var path: [RouterDestination] = []

    func navigate(to destination: RouterDestination) {
        path.append(destination)
    }

    func popBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeAll()
    }
}

extension View {
    func withAppRouter() -> some View {
        navigationDestination(for: RouterDestination.self) { destination in
            switch destination {
            case .home:
                HomeView()
            }
        }
    }
}
