import SwiftUI

struct AppShellView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        Group {
            if appState.hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingFlowView()
            }
        }
        .preferredColorScheme(nil)
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView(viewModel: HomeViewModel())
            }
            .tabItem { Label("Home", systemImage: "sparkles") }

            NavigationStack {
                ChatListView(viewModel: ChatListViewModel())
            }
            .tabItem { Label("Chats", systemImage: "message.fill") }

            NavigationStack {
                LiveHostsView(viewModel: LiveHostsViewModel())
            }
            .tabItem { Label("Live", systemImage: "dot.radiowaves.left.and.right") }

            NavigationStack {
                ProfileView(viewModel: ProfileViewModel())
            }
            .tabItem { Label("Profile", systemImage: "person.crop.circle.fill") }
        }
        .tint(.pink)
    }
}
