import SwiftUI

struct ReportUserView: View {
    let userName: String
    @Environment(\.dismiss) private var dismiss
    @State private var reason = "Harassment"

    var body: some View {
        NavigationStack {
            Form {
                Section("Report \(userName)") {
                    Picker("Reason", selection: $reason) {
                        Text("Harassment").tag("Harassment")
                        Text("Nudity or sexual content").tag("Nudity or sexual content")
                        Text("Spam or scam").tag("Spam or scam")
                        Text("Underage user").tag("Underage user")
                    }
                    Text("Future moderation integration: upload report metadata, call snapshots where lawful, chat evidence, and reviewer workflow hooks here.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Button("Submit Mock Report") { dismiss() }
            }
            .navigationTitle("Report")
        }
    }
}
