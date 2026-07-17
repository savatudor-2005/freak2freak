import SwiftUI

enum RouterDestination: Hashable {
    case splash
    case login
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
            case .splash:
                SplashView()
                    .navigationBarBackButtonHidden(true)

            case .login:
                LoginView()
                    .navigationBarBackButtonHidden(true)

            case .home:
                HomeView()
                    .navigationBarBackButtonHidden(true)

            }
        }
    }
}
