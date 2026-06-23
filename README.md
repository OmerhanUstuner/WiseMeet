# WiseMeet

WiseMeet is an iOS-only SwiftUI prototype for a random video chat and social discovery app. It includes onboarding, mock matching, a video-call interface, chat, live rooms, profile, monetization screens, and safety flows.

## Architecture

- SwiftUI with `NavigationStack` and `TabView`.
- MVVM for feature state and user actions.
- `AppState` owns shared prototype state such as profile, coins, friends, and mock chats.
- Mock data is centralized in `WiseMeet/Models/MockData.swift`.
- No backend, authentication, payments, or WebRTC implementation is included yet.

## Folder Structure

- `WiseMeet/App`: app entry, root shell, shared app state.
- `WiseMeet/Components`: reusable visual components.
- `WiseMeet/Models`: data models and mock fixtures.
- `WiseMeet/Features/Onboarding`: welcome, 18+ warning, login placeholder, profile setup, permission copy.
- `WiseMeet/Features/Home`: matching entry point and filters.
- `WiseMeet/Features/Matching`: searching simulation, match found, mock video-call UI.
- `WiseMeet/Features/Chat`: friends, chat list, and text chat.
- `WiseMeet/Features/Live`: live host list and live room mockup.
- `WiseMeet/Features/Profile`: profile, edit profile, settings, logout.
- `WiseMeet/Features/Monetization`: WiseCoins, Premium, gifts.
- `WiseMeet/Features/Safety`: reports, guidelines, Terms and Privacy placeholders.

## How To Run

1. Open `WiseMeet.xcodeproj` in Xcode 16 or newer.
2. Select the `WiseMeet` scheme.
3. Choose an iOS Simulator running iOS 16 or newer.
4. Build and run.

The bundle/display name is `WiseMeet`, and the minimum deployment target is iOS 16.

## Mocked Parts

- Phone/email login is a placeholder.
- Profile photos use SF Symbol placeholders instead of uploaded images.
- Matching waits briefly, then selects a mock user.
- Video calls show local and remote video placeholders.
- Chat uses local mock messages only.
- Live rooms, gifts, coins, premium packages, reports, and block actions are UI-only.

## Future Backend Requirements

- User accounts, profiles, friend graph, blocks, reports, and device/session state.
- Realtime chat storage and delivery.
- Matchmaking service with availability, filters, rate limits, and safety checks.
- Push notifications for friends, chat, live rooms, and moderation outcomes.
- Media storage for profile photos and optional report evidence.

## Future WebRTC Integration Plan

- Add a signaling backend for match rooms and live rooms.
- Introduce a `WebRTCClient` service behind the matching view model.
- Replace video placeholders with local camera preview and remote media renderers.
- Add connection states, retry, network quality, audio routing, and teardown.
- Enforce moderation hooks around call start, report, block, and end-call events.

## Future Payment Integration Plan

- Replace fake packages with StoreKit products and subscriptions.
- Validate purchases server-side before granting WiseCoins or Premium.
- Track entitlement status in user profile state.
- Add restore purchases, subscription management, and purchase error handling.

## Future Moderation And Safety Plan

- Age-gate and policy acknowledgement should be enforced server-side.
- Add automated abuse detection for chat, live rooms, and video metadata.
- Store block/report events and prevent rematches with blocked users.
- Build reviewer tools for report queues, evidence review, and enforcement.
- Add rate limits, suspicious-account scoring, and region-specific compliance controls.
