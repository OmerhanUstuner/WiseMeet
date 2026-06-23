import SwiftUI

@main
struct WiseMeetApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            AppShellView()
                .environmentObject(appState)
        }
    }
}
