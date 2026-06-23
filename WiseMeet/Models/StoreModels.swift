import Foundation

struct CoinPackage: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let coins: Int
    let price: String
    let badge: String?
}

struct PremiumPackage: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let price: String
}
