import SwiftUI

struct LiveRoomView: View {
    let host: LiveHost
    @State private var showGifts = false

    var body: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(colors: [.black, .purple.opacity(0.7)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 18) {
                Spacer()
                ProfileAvatar(profile: host.profile, size: 132)
                Text(host.title)
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                Text("Mock live stream room • \(host.viewerCount) viewers")
                    .foregroundStyle(.white.opacity(0.68))
                Spacer()
                HStack {
                    TextField("Say something nice", text: .constant(""))
                        .textFieldStyle(.roundedBorder)
                    Button {
                        showGifts = true
                    } label: {
                        Image(systemName: "gift.fill")
                            .frame(width: 48, height: 48)
                            .background(.pink, in: Circle())
                            .foregroundStyle(.white)
                    }
                }
                .padding()
            }
            .foregroundStyle(.white)
        }
        .navigationTitle(host.profile.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showGifts) { GiftPanelView() }
    }
}
