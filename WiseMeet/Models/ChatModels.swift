import Foundation

struct ChatMessage: Identifiable, Hashable {
    let id = UUID()
    let senderName: String
    let text: String
    let timestamp: Date
    let isMine: Bool
}

struct ChatThread: Identifiable, Hashable {
    let id = UUID()
    let friend: UserProfile
    var messages: [ChatMessage]

    var lastMessage: String {
        messages.last?.text ?? "Say hello"
    }
}
