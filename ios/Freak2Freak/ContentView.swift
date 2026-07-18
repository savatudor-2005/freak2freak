import SwiftUI

struct ContentView: View {
    var body: some View {
        MainTabView()
            .environment(Router())
    }
}

#Preview {
    ContentView()
}
