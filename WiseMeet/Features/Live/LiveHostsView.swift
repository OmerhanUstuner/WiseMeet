import SwiftUI

struct LiveHostsView: View {
    @StateObject var viewModel: LiveHostsViewModel

    init(viewModel: LiveHostsViewModel = LiveHostsViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.hosts) { host in
                        NavigationLink {
                            LiveRoomView(host: host)
                        } label: {
                            LiveHostCard(host: host)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .foregroundStyle(.white)
        .navigationTitle("Live")
    }
}

private struct LiveHostCard: View {
    let host: LiveHost

    var body: some View {
        GlassCard {
            HStack(spacing: 14) {
                ProfileAvatar(profile: host.profile, size: 70)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("LIVE")
                            .font(.caption.bold())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.red, in: Capsule())
                        Text("\(host.viewerCount) viewers")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.66))
                    }
                    Text(host.title)
                        .font(.headline)
                    Text(host.tags.joined(separator: " • "))
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.7))
                }
                Spacer()
                Image(systemName: "chevron.right")
            }
        }
    }
}
