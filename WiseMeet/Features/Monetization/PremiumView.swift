import SwiftUI

struct PremiumView: View {
    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 16) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.yellow)
                    Text("WiseMeet Premium")
                        .font(.largeTitle.bold())
                    Text("Priority matching, premium filters, profile boosts, and bonus gifts.")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.72))
                    ForEach(MockData.premiumPackages) { package in
                        GlassCard {
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(package.title).font(.headline)
                                    Text(package.subtitle)
                                        .font(.subheadline)
                                        .foregroundStyle(.white.opacity(0.68))
                                }
                                Spacer()
                                Text(package.price)
                                    .font(.headline)
                            }
                        }
                    }
                    Text("Future payment integration: map these mock plans to StoreKit subscription products and verify entitlement status from the backend.")
                        .font(.footnote)
                        .foregroundStyle(.white.opacity(0.58))
                }
                .padding()
            }
        }
        .foregroundStyle(.white)
        .navigationTitle("Premium")
    }
}

struct GiftPanelView: View {
    let gifts = [("Rose", "rose.fill", 10), ("Star", "star.fill", 25), ("Crown", "crown.fill", 100)]

    var body: some View {
        NavigationStack {
            List(gifts, id: \.0) { gift in
                HStack {
                    Image(systemName: gift.1)
                        .foregroundStyle(.pink)
                    Text(gift.0)
                    Spacer()
                    Text("\(gift.2) coins")
                }
            }
            .navigationTitle("Send Gift")
        }
    }
}
