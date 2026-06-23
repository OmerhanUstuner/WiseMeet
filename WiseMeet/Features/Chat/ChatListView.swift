import SwiftUI

struct ChatListView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject var viewModel: ChatListViewModel

    init(viewModel: ChatListViewModel = ChatListViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        List {
            Section("Friends") {
                ForEach(appState.friends) { friend in
                    HStack {
                        ProfileAvatar(profile: friend, size: 44)
                        VStack(alignment: .leading) {
                            Text(friend.name).font(.headline)
                            Text(friend.country).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            Section("Chats") {
                ForEach(appState.chats) { thread in
                    NavigationLink {
                        ChatDetailView(viewModel: ChatDetailViewModel(thread: thread))
                    } label: {
                        HStack {
                            ProfileAvatar(profile: thread.friend, size: 48)
                            VStack(alignment: .leading) {
                                Text(thread.friend.name).font(.headline)
                                Text(thread.lastMessage)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Chats")
        .searchable(text: $viewModel.searchText)
    }
}
