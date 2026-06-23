import SwiftUI

struct VideoCallView: View {
    let profile: UserProfile
    @ObservedObject var viewModel: MatchingViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showReport = false
    @State private var showGiftPanel = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 12) {
                remoteVideoPlaceholder
                controls
            }
            localPreview
        }
        .navigationTitle(profile.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showReport) {
            ReportUserView(userName: profile.name)
        }
        .sheet(isPresented: $showGiftPanel) {
            GiftPanelView()
        }
    }

    private var remoteVideoPlaceholder: some View {
        ZStack {
            LinearGradient(colors: [.purple.opacity(0.75), .blue.opacity(0.45)], startPoint: .top, endPoint: .bottom)
            VStack(spacing: 14) {
                ProfileAvatar(profile: profile, size: 130)
                Text("\(profile.name)'s video")
                    .font(.title.bold())
                Text("Remote WebRTC stream placeholder")
                    .foregroundStyle(.white.opacity(0.66))
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .padding([.horizontal, .top])
    }

    private var localPreview: some View {
        VStack {
            HStack {
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(.white.opacity(0.16))
                    VStack {
                        Image(systemName: viewModel.isCameraOff ? "video.slash.fill" : "person.crop.square.fill")
                            .font(.title)
                        Text("You")
                            .font(.caption.bold())
                    }
                    .foregroundStyle(.white)
                }
                .frame(width: 118, height: 154)
                .padding(24)
            }
            Spacer()
        }
    }

    private var controls: some View {
        VStack(spacing: 14) {
            HStack(spacing: 14) {
                callButton(systemImage: viewModel.isMuted ? "mic.slash.fill" : "mic.fill") { viewModel.isMuted.toggle() }
                callButton(systemImage: viewModel.isCameraOff ? "video.slash.fill" : "video.fill") { viewModel.isCameraOff.toggle() }
                callButton(systemImage: "gift.fill") { showGiftPanel = true }
                callButton(systemImage: "person.badge.plus.fill") {
                    // Future backend integration: persist friend requests and notifications here.
                }
            }
            HStack(spacing: 14) {
                callButton(systemImage: "exclamationmark.bubble.fill") { showReport = true }
                callButton(systemImage: "hand.raised.fill") {
                    // Future moderation integration: block the account server-side and prevent rematches.
                    viewModel.isBlocked = true
                    dismiss()
                }
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "phone.down.fill")
                        .font(.title3.bold())
                        .frame(width: 68, height: 54)
                        .background(.red, in: Capsule())
                        .foregroundStyle(.white)
                }
            }
        }
        .padding(.bottom, 20)
    }

    private func callButton(systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.title3.bold())
                .frame(width: 54, height: 54)
                .background(.white.opacity(0.16), in: Circle())
                .foregroundStyle(.white)
        }
        .buttonStyle(.plain)
    }
}
