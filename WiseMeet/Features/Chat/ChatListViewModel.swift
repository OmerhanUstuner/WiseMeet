import Foundation

@MainActor
final class ChatListViewModel: ObservableObject {
    @Published var searchText = ""
}
