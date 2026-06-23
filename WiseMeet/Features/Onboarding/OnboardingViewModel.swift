import Foundation

@MainActor
final class OnboardingViewModel: ObservableObject {
    @Published var step: Int = 0
    @Published var name = ""
    @Published var age = 18
    @Published var gender: Gender = .preferNotToSay
    @Published var country = "Global"
    @Published var photoSymbol = "person.crop.circle.fill"

    var profile: UserProfile {
        UserProfile(name: name.isEmpty ? "New Friend" : name, age: age, gender: gender, country: country, photoSymbol: photoSymbol, bio: "Ready to meet people on WiseMeet.")
    }

    func next() {
        step += 1
    }
}
