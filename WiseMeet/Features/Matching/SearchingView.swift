import SwiftUI

struct SearchingView: View {
    @ObservedObject var viewModel: MatchingViewModel

    var body: some View {
        ZStack {
            GradientBackground()
            switch viewModel.phase {
            case .searching:
                SearchingContentView()
                    .task { viewModel.startSearch() }
            case .found(let profile):
                MatchFoundView(profile: profile) {
                    viewModel.beginCall(with: profile)
                }
            case .inCall(let profile):
                VideoCallView(profile: profile, viewModel: viewModel)
            }
        }
        .foregroundStyle(.white)
    }
}

private struct SearchingContentView: View {
    @State private var pulse = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            ZStack {
                Circle()
                    .stroke(.pink.opacity(0.28), lineWidth: 18)
                    .scaleEffect(pulse ? 1.25 : 0.75)
                    .opacity(pulse ? 0.2 : 1)
                WiseMeetLogo(size: 94)
            }
            .frame(width: 180, height: 180)
            .animation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true), value: pulse)
            Text("Searching worldwide...")
                .font(.title.bold())
            Text("Finding a friendly mock match for your prototype session.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.7))
            Spacer()
        }
        .padding()
        .onAppear { pulse = true }
    }
}

private struct MatchFoundView: View {
    let profile: UserProfile
    let startCall: () -> Void

    var body: some View {
        VStack(spacing: 22) {
            Spacer()
            ProfileAvatar(profile: profile, size: 120)
            Text("Match Found")
                .font(.largeTitle.bold())
            Text("\(profile.name), \(profile.age) • \(profile.country)")
                .font(.title3)
                .foregroundStyle(.white.opacity(0.78))
            Text(profile.bio)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.68))
            Spacer()
            PrimaryButton(title: "Start Mock Call", systemImage: "video.fill", action: startCall)
        }
        .padding(28)
    }
}
