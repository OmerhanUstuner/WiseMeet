import Foundation

@MainActor
final class MatchingViewModel: ObservableObject {
    enum Phase {
        case searching
        case found(UserProfile)
        case inCall(UserProfile)
    }

    @Published var phase: Phase = .searching
    @Published var isMuted = false
    @Published var isCameraOff = false
    @Published var isBlocked = false

    func startSearch() {
        phase = .searching
        Task {
            try? await Task.sleep(nanoseconds: 1_800_000_000)
            phase = .found(MockData.friends.randomElement() ?? MockData.friends[0])
        }
    }

    func beginCall(with profile: UserProfile) {
        // Future WebRTC integration: create/join a signaling room and attach local/remote media tracks here.
        phase = .inCall(profile)
    }
}
