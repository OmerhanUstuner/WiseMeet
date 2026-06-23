import Foundation

enum MockData {
    static let countries = ["Global", "United States", "Turkey", "Brazil", "Japan", "France", "India", "Germany"]

    static let currentUser = UserProfile(
        name: "Alex",
        age: 24,
        gender: .preferNotToSay,
        country: "Global",
        photoSymbol: "person.crop.circle.fill",
        bio: "Here to meet kind people around the world."
    )

    static let friends: [UserProfile] = [
        UserProfile(name: "Maya", age: 23, gender: .woman, country: "Brazil", photoSymbol: "sun.max.fill", bio: "Music, travel, late-night chats."),
        UserProfile(name: "Kenji", age: 27, gender: .man, country: "Japan", photoSymbol: "camera.fill", bio: "Street photos and coffee."),
        UserProfile(name: "Lina", age: 25, gender: .woman, country: "France", photoSymbol: "heart.circle.fill", bio: "Learning languages one call at a time."),
        UserProfile(name: "Deniz", age: 29, gender: .nonBinary, country: "Turkey", photoSymbol: "globe.europe.africa.fill", bio: "Live rooms and friendly debates.")
    ]

    static let chatThreads: [ChatThread] = friends.map { friend in
        ChatThread(friend: friend, messages: [
            ChatMessage(senderName: friend.name, text: "Hey, great matching with you!", timestamp: .now.addingTimeInterval(-3600), isMine: false),
            ChatMessage(senderName: "Alex", text: "Same here. What is your favorite city?", timestamp: .now.addingTimeInterval(-3000), isMine: true)
        ])
    }

    static let liveHosts: [LiveHost] = [
        LiveHost(profile: friends[0], title: "Brazilian music night", viewerCount: 1280, tags: ["Music", "Global"]),
        LiveHost(profile: friends[1], title: "Tokyo walk and talk", viewerCount: 842, tags: ["Travel", "Culture"]),
        LiveHost(profile: friends[2], title: "French practice room", viewerCount: 509, tags: ["Language", "Chill"]),
        LiveHost(profile: friends[3], title: "Meet new friends", viewerCount: 1904, tags: ["Social", "18+"])
    ]

    static let coinPackages: [CoinPackage] = [
        CoinPackage(title: "100 WiseCoins", coins: 100, price: "$0.99", badge: nil),
        CoinPackage(title: "500 WiseCoins", coins: 500, price: "$3.99", badge: "Popular"),
        CoinPackage(title: "1000 WiseCoins", coins: 1000, price: "$6.99", badge: "Best value")
    ]

    static let premiumPackages: [PremiumPackage] = [
        PremiumPackage(title: "Weekly WiseMeet Premium", subtitle: "Premium filters, profile boost, and bonus gifts.", price: "$4.99"),
        PremiumPackage(title: "Monthly WiseMeet Premium", subtitle: "Best for regular matching and global discovery.", price: "$12.99")
    ]
}
