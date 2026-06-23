import SwiftUI

struct OnboardingFlowView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject private var viewModel = OnboardingViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                VStack {
                    TabView(selection: $viewModel.step) {
                        WelcomeStepView(action: viewModel.next).tag(0)
                        AgeWarningStepView(action: viewModel.next).tag(1)
                        LoginPlaceholderStepView(action: viewModel.next).tag(2)
                        ProfileSetupStepView(viewModel: viewModel).tag(3)
                        PermissionStepView {
                            appState.finishOnboarding(with: viewModel.profile)
                        }.tag(4)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .always))
                }
            }
        }
    }
}

private struct WelcomeStepView: View {
    let action: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            WiseMeetLogo(size: 92)
            Text("WiseMeet")
                .font(.largeTitle.bold())
            Text("Random video chat, live rooms, and social discovery with people around the world.")
                .font(.title3)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.76))
            Spacer()
            PrimaryButton(title: "Get Started", systemImage: "arrow.right", action: action)
        }
        .padding(28)
        .foregroundStyle(.white)
    }
}

private struct AgeWarningStepView: View {
    let action: () -> Void

    var body: some View {
        VStack(spacing: 22) {
            Spacer()
            Image(systemName: "18.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.pink)
            Text("18+ Community")
                .font(.largeTitle.bold())
            Text("WiseMeet is designed for adults. Be respectful, keep conversations safe, and follow the community guidelines.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.78))
            NavigationLink("Read Community Guidelines") {
                CommunityGuidelinesView()
            }
            .foregroundStyle(.cyan)
            Spacer()
            PrimaryButton(title: "I Am 18 or Older", systemImage: "checkmark.seal.fill", action: action)
            HStack {
                NavigationLink("Terms") { LegalPlaceholderView(title: "Terms") }
                Text("and")
                NavigationLink("Privacy") { LegalPlaceholderView(title: "Privacy") }
            }
            .font(.footnote)
            .foregroundStyle(.white.opacity(0.7))
        }
        .padding(28)
        .foregroundStyle(.white)
    }
}

private struct LoginPlaceholderStepView: View {
    let action: () -> Void

    var body: some View {
        VStack(spacing: 18) {
            Spacer()
            Text("Sign in")
                .font(.largeTitle.bold())
            Text("Phone and email login are mocked for this prototype.")
                .foregroundStyle(.white.opacity(0.74))
            GlassCard {
                VStack(spacing: 12) {
                    Label("Continue with phone", systemImage: "phone.fill")
                    Divider().background(.white.opacity(0.2))
                    Label("Continue with email", systemImage: "envelope.fill")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            Text("Future Firebase/Auth integration: add Sign in with Apple, phone OTP, email links, and backend session handling here.")
                .font(.footnote)
                .foregroundStyle(.white.opacity(0.56))
            Spacer()
            PrimaryButton(title: "Continue Prototype", systemImage: "person.fill.checkmark", action: action)
        }
        .padding(28)
        .foregroundStyle(.white)
    }
}

private struct ProfileSetupStepView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                Text("Create Profile")
                    .font(.largeTitle.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)
                ProfileAvatar(profile: viewModel.profile, size: 96)
                TextField("Name", text: $viewModel.name)
                    .textFieldStyle(.roundedBorder)
                Stepper("Age: \(viewModel.age)", value: $viewModel.age, in: 18...99)
                Picker("Gender", selection: $viewModel.gender) {
                    ForEach(Gender.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.menu)
                Picker("Country", selection: $viewModel.country) {
                    ForEach(MockData.countries, id: \.self) { Text($0).tag($0) }
                }
                .pickerStyle(.menu)
                Picker("Photo", selection: $viewModel.photoSymbol) {
                    Text("Person").tag("person.crop.circle.fill")
                    Text("Heart").tag("heart.circle.fill")
                    Text("Globe").tag("globe.europe.africa.fill")
                    Text("Star").tag("star.circle.fill")
                }
                .pickerStyle(.segmented)
                PrimaryButton(title: "Continue", systemImage: "arrow.right", action: viewModel.next)
            }
            .padding(28)
        }
        .foregroundStyle(.white)
    }
}

private struct PermissionStepView: View {
    let action: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Text("Camera & Microphone")
                .font(.largeTitle.bold())
            GlassCard {
                VStack(alignment: .leading, spacing: 16) {
                    Label("Camera access for future video matching", systemImage: "camera.fill")
                    Label("Microphone access for future calls and live rooms", systemImage: "mic.fill")
                }
            }
            Text("Prototype note: real permission requests should be triggered just before live camera/microphone use.")
                .font(.footnote)
                .foregroundStyle(.white.opacity(0.6))
            Spacer()
            PrimaryButton(title: "Enter WiseMeet", systemImage: "video.fill", action: action)
        }
        .padding(28)
        .foregroundStyle(.white)
    }
}
