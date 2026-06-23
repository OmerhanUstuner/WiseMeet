import Foundation

@MainActor
final class LiveHostsViewModel: ObservableObject {
    @Published var hosts = MockData.liveHosts
}
