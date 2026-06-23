import Foundation

@MainActor
final class ChatDetailViewModel: ObservableObject {
    @Published var thread: ChatThread
    @Published var draft = ""

    init(thread: ChatThread) {
        self.thread = thread
    }

    func sendMessage() {
        let trimmed = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        // Future backend integration: send through a realtime database or chat service here.
        thread.messages.append(ChatMessage(senderName: "Me", text: trimmed, timestamp: .now, isMine: true))
        draft = ""
    }
}
