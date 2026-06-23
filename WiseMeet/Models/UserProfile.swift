import Foundation

enum Gender: String, CaseIterable, Identifiable {
    case woman = "Woman"
    case man = "Man"
    case nonBinary = "Non-binary"
    case preferNotToSay = "Prefer not to say"

    var id: String { rawValue }
}

struct UserProfile: Identifiable, Hashable {
    let id: UUID
    var name: String
    var age: Int
    var gender: Gender
    var country: String
    var photoSymbol: String
    var bio: String

    init(id: UUID = UUID(), name: String, age: Int, gender: Gender, country: String, photoSymbol: String, bio: String) {
        self.id = id
        self.name = name
        self.age = age
        self.gender = gender
        self.country = country
        self.photoSymbol = photoSymbol
        self.bio = bio
    }
}
