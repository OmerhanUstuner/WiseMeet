import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject var viewModel: HomeViewModel

    init(viewModel: HomeViewModel = HomeViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 22) {
                    HStack {
                        WiseMeetLogo(size: 50)
                        VStack(alignment: .leading) {
                            Text("WiseMeet")
                                .font(.title.bold())
                            Text("Global social discovery")
                                .foregroundStyle(.white.opacity(0.65))
                        }
                        Spacer()
                        CoinsBadge(balance: appState.coinsBalance)
                    }

                    GlassCard {
                        VStack(spacing: 18) {
                            Image(systemName: "globe.americas.fill")
                                .font(.system(size: 58))
                                .foregroundStyle(.cyan)
                            Text("Meet someone new")
                                .font(.title2.bold())
                            Text("Start a mock random match and preview the future video call experience.")
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.white.opacity(0.72))
                            PrimaryButton(title: "Start Matching", systemImage: "video.fill") {
                                viewModel.showMatching = true
                            }
                        }
                    }

                    filters

                    NavigationLink {
                        PremiumView()
                    } label: {
                        GlassCard {
                            HStack {
                                Image(systemName: "lock.fill")
                                    .foregroundStyle(.yellow)
                                VStack(alignment: .leading) {
                                    Text("Premium filters locked")
                                        .font(.headline)
                                    Text("Unlock advanced region, interest, and priority matching filters.")
                                        .font(.subheadline)
                                        .foregroundStyle(.white.opacity(0.64))
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
                .padding()
            }
        }
        .foregroundStyle(.white)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showMatching) {
            NavigationStack {
                SearchingView(viewModel: MatchingViewModel())
            }
        }
    }

    private var filters: some View {
        GlassCard {
            VStack(spacing: 14) {
                Picker("Country", selection: $viewModel.country) {
                    ForEach(MockData.countries, id: \.self) { Text($0).tag($0) }
                }
                Picker("Gender", selection: $viewModel.gender) {
                    ForEach(Gender.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            .pickerStyle(.menu)
        }
    }
}
