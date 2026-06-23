import Foundation

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var isEditing = false
}
