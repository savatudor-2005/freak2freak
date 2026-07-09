import SwiftUI

@main
struct Freak2FreakApp: App {
    @State private var router = Router()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                ContentView()
                    .withAppRouter()
            }
            .environment(router)
        }
    }
}
