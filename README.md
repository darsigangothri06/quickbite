# QuickBite

A Flutter food ordering app with offline-first architecture, built using Riverpod for state management and Hive for local persistence.

## Architecture

- **MVVM + Layered**: Presentation -> Service (Riverpod Notifiers) -> Data (Repositories + Hive) -> Network (In-Memory Simulated API)
- **Offline-first**: All data cached in Hive, mutations queued and synced via Store & Forward pattern
- **Theming**: Light/Dark/System with Material 3 ColorScheme.fromSeed

## Tech Stack

- Flutter 3.41+ / Dart 3.11+
- Riverpod (Notifier/AsyncNotifier/StreamNotifier with codegen)
- GoRouter with StatefulShellRoute
- Hive for local persistence
- Freezed for immutable data classes
- flutter_screenutil for responsive sizing

## Getting Started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Folder Structure

```
lib/
  core/         - constants, error, extensions, router, theme, utils, widgets
  data/         - models, repositories, local (Hive), seed data
  network/      - InMemoryApiClient, InMemoryDataStore, ConnectivityMonitor
  services/     - SyncDaemon, NotificationService, TelemetryService
  features/     - Feature modules (onboarding, home, search, restaurant, cart, etc.)
  providers/    - Global providers (connectivity, sync status)
```

## Features

- Restaurant browsing with category filters
- Menu customization (sizes, toppings, special instructions)
- Cart with same-restaurant validation
- Checkout with order tracking (simulated delivery progress)
- Search across restaurants and menu items
- Favorites
- Profile, saved addresses, payment methods
- Notifications (local push for order status)
- Onboarding flow
- Offline support with sync daemon
- Light/Dark theme with persistence
