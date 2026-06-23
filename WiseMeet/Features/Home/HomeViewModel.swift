import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var country = "Global"
    @Published var gender: Gender = .preferNotToSay
    @Published var showMatching = false
}
