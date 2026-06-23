import SwiftUI

struct LegalPlaceholderView: View {
    let title: String

    var body: some View {
        Text("\(title) placeholder for the WiseMeet prototype. Add production legal content before launch.")
            .padding()
            .navigationTitle(title)
    }
}
