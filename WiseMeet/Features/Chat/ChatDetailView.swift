import SwiftUI

struct ChatDetailView: View {
    @StateObject var viewModel: ChatDetailViewModel

    init(viewModel: ChatDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.thread.messages) { message in
                        MessageBubble(message: message)
                    }
                }
                .padding()
            }
            HStack {
                TextField("Message \(viewModel.thread.friend.name)", text: $viewModel.draft)
                    .textFieldStyle(.roundedBorder)
                Button(action: viewModel.sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .font(.title3)
                }
            }
            .padding()
        }
        .navigationTitle(viewModel.thread.friend.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct MessageBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isMine { Spacer() }
            Text(message.text)
                .padding(12)
                .background(message.isMine ? Color.pink : Color.secondary.opacity(0.18), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .foregroundStyle(message.isMine ? .white : .primary)
            if !message.isMine { Spacer() }
        }
    }
}
