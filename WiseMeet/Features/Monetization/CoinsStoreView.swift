import SwiftUI

struct CoinsStoreView: View {
    var body: some View {
        List(MockData.coinPackages) { package in
            HStack {
                Image(systemName: "bolt.circle.fill")
                    .font(.title)
                    .foregroundStyle(.yellow)
                VStack(alignment: .leading) {
                    HStack {
                        Text(package.title).font(.headline)
                        if let badge = package.badge {
                            Text(badge)
                                .font(.caption.bold())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.pink.opacity(0.18), in: Capsule())
                        }
                    }
                    Text("\(package.coins) coins for gifts and boosts")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(package.price).font(.headline)
            }
        }
        .navigationTitle("WiseCoins")
        .safeAreaInset(edge: .bottom) {
            Text("No real payment integration yet. Future payment integration: add StoreKit products, receipt validation, and server-side purchase fulfillment here.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding()
                .background(.thinMaterial)
        }
    }
}
