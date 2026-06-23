import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject var viewModel: ProfileViewModel

    init(viewModel: ProfileViewModel = ProfileViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 16) {
                    ProfileAvatar(profile: appState.currentUser, size: 110)
                    Text(appState.currentUser.name)
                        .font(.largeTitle.bold())
                    Text("\(appState.currentUser.age) • \(appState.currentUser.country)")
                        .foregroundStyle(.white.opacity(0.7))
                    GlassCard {
                        HStack {
                            Label("\(appState.coinsBalance) WiseCoins", systemImage: "bolt.circle.fill")
                            Spacer()
                            NavigationLink("Buy") { CoinsStoreView() }
                        }
                    }
                    NavigationLink {
                        PremiumView()
                    } label: {
                        GlassCard {
                            HStack {
                                Image(systemName: "crown.fill").foregroundStyle(.yellow)
                                VStack(alignment: .leading) {
                                    Text("WiseMeet Premium")
                                        .font(.headline)
                                    Text(appState.isPremium ? "Active" : "Unlock premium filters and boosts")
                                        .foregroundStyle(.white.opacity(0.66))
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                        }
                    }
                    .buttonStyle(.plain)
                    Button("Edit Profile") { viewModel.isEditing = true }
                        .buttonStyle(.borderedProminent)
                    NavigationLink("Settings") { SettingsView() }
                    NavigationLink("Community Guidelines") { CommunityGuidelinesView() }
                    Button(role: .destructive) { appState.logout() } label: {
                        Text("Logout")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }
                .padding()
            }
        }
        .foregroundStyle(.white)
        .navigationTitle("Profile")
        .sheet(isPresented: $viewModel.isEditing) {
            EditProfileView(profile: $appState.currentUser)
        }
    }
}

private struct EditProfileView: View {
    @Binding var profile: UserProfile
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $profile.name)
                Stepper("Age: \(profile.age)", value: $profile.age, in: 18...99)
                Picker("Gender", selection: $profile.gender) {
                    ForEach(Gender.allCases) { Text($0.rawValue).tag($0) }
                }
                Picker("Country", selection: $profile.country) {
                    ForEach(MockData.countries, id: \.self) { Text($0).tag($0) }
                }
                TextField("Bio", text: $profile.bio, axis: .vertical)
            }
            .navigationTitle("Edit Profile")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
