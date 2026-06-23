import SwiftUI

struct CommunityGuidelinesView: View {
    var body: some View {
        List {
            Label("Adults only: WiseMeet is for users 18 and older.", systemImage: "18.circle.fill")
            Label("Respect boundaries and end a call anytime.", systemImage: "hand.raised.fill")
            Label("No harassment, hate, scams, or explicit abuse.", systemImage: "exclamationmark.shield.fill")
            Label("Report and block unsafe behavior immediately.", systemImage: "flag.fill")
        }
        .navigationTitle("Guidelines")
    }
}
