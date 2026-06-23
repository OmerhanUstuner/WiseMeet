import SwiftUI

struct CoinsBadge: View {
    let balance: Int

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "bolt.circle.fill")
                .foregroundStyle(.yellow)
            Text("\(balance)")
                .font(.headline)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.black.opacity(0.22), in: Capsule())
    }
}
