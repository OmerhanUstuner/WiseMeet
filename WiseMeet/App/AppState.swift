import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var hasCompletedOnboarding = false
    @Published var currentUser = MockData.currentUser
    @Published var coinsBalance = 240
    @Published var isPremium = false
    @Published var friends = MockData.friends
    @Published var chats = MockData.chatThreads

    func finishOnboarding(with profile: UserProfile) {
        currentUser = profile
        hasCompletedOnboarding = true
    }

    func logout() {
        // Future Firebase/backend integration: revoke the session, unregister push tokens, and clear cached user data here.
        hasCompletedOnboarding = false
    }
}
