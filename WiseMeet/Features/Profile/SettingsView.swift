import SwiftUI

struct SettingsView: View {
    var body: some View {
        Form {
            Section("Account") {
                Toggle("Show online status", isOn: .constant(true))
                Toggle("Allow friend requests", isOn: .constant(true))
            }
            Section("Safety") {
                NavigationLink("Community Guidelines") { CommunityGuidelinesView() }
                NavigationLink("Terms") { LegalPlaceholderView(title: "Terms") }
                NavigationLink("Privacy") { LegalPlaceholderView(title: "Privacy") }
            }
        }
        .navigationTitle("Settings")
    }
}
