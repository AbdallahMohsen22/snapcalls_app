# Snapcalls — Voice, Video & Chat

A real-time communication app for iOS and Android: one-to-one and group voice and video calling, chat, and group conferencing, with a native iOS CallKit incoming-call experience.

Available on the App Store: https://apps.apple.com/sa/app/snapcalls/id6757955965

## Features

- Voice and video calling, one-to-one and group
- Chat and group conferencing
- Native iOS CallKit integration for incoming calls
- Push notifications for calls and messages (Firebase Cloud Messaging + local notifications)
- Media sharing (image picker)
- Google Maps / location sharing
- Offline-first caching with Hive

## Tech stack

- Flutter / Dart
- State management: BLoC/Cubit (flutter_bloc, hydrated_bloc)
- Networking: Dio + Retrofit, HTTP/2, cache and smart-retry interceptors
- Dependency injection: get_it + injectable
- Immutable models: Freezed
- Firebase: Cloud Messaging, Crashlytics
- Local storage: Hive
- Native iOS CallKit integration
