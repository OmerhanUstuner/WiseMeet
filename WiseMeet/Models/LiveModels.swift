import Foundation

struct LiveHost: Identifiable, Hashable {
    let id = UUID()
    let profile: UserProfile
    let title: String
    let viewerCount: Int
    let tags: [String]
}
