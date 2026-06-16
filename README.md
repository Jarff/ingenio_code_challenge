# Ingeno Code Challenge

Flutter application that displays a list of team members loaded from a local JSON file. The project follows **Clean Architecture** with feature based organization, **BLoC** for state management, and **dependency injection** using `get_it` + `injectable`.

## Screenshots

**Android**

![Team list on Android](assets/images/android-team-list.png)

**iOS**

![Team list on iOS](assets/images/ios-team-list.png)

## Features

- Loading indicator while team data is fetched (with a simulated 2 second network delay)
- Scrollable list of team members with avatar, name, role, and bio
- Delete team members via the trash icon
- Empty state when all members have been removed
- Avatar fallback to initials when the profile image cannot be loaded
- Unit and widget tests for each architecture layer

## Tech Stack

| Category | Package |
|----------|---------|
| State management | `flutter_bloc` |
| Navigation | `go_router` |
| Dependency injection | `get_it`, `injectable` |
| Code generation | `build_runner`, `injectable_generator` |
| Testing | `flutter_test`, `bloc_test`, `mocktail`, `fake_async` |

## Requirements

Before running the project, make sure you have:

- **Flutter SDK** `3.44.2` (recommended)
- **Dart SDK** `^3.12.2` (bundled with Flutter)
- A configured device or emulator (iOS Simulator, Android Emulator, or physical device)
- For iOS: Xcode
- For Android: Android Studio with Android SDK

### Recommended: FVM (Flutter Version Management)

This repository includes an `.fvmrc` file pinning Flutter `3.44.2`. Using [FVM](https://fvm.app/) helps everyone run the same Flutter version.

[FVM Installation Setup](https://fvm.app/documentation/getting-started/installation)

```bash
# Install the project's Flutter version
fvm install

# Use FVM for all commands below, e.g.:
fvm flutter pub get
fvm flutter run
```

If you do not use FVM, verify your Flutter version:

```bash
flutter --version
```

Your Dart version should be **3.12.2 or newer**.

## Getting Started

### 1. Install dependencies

```bash
flutter pub get
```

With FVM:

```bash
fvm flutter pub get
```

### 2. Generate dependency injection code

This project uses `injectable` code generation. Run `build_runner` after cloning or whenever you change `@injectable` annotations:

```bash
dart run build_runner build --delete-conflicting-outputs
```

With FVM:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
```

> **Note:** `lib/inject/app_injector.config.dart` is generated. Do not edit it manually.

### 3. Run the app

List available devices:

```bash
flutter devices
```

Run on a connected device or simulator:

```bash
flutter run
```

### 4. Run tests

```bash
flutter test
```

Run a single test file:

```bash
flutter test test/features/team/application/team_bloc_test.dart
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app/                      # App shell (MaterialApp, global navigation)
│   └── navigation/
├── core/                     # Shared constants (route paths)
├── features/
│   └── team/                 # Team feature (feature first Clean Architecture)
│       ├── domain/           # Entities, repository contracts, use cases
│       ├── application/      # BLoC (events, states)
│       ├── data/             # Models, datasources, repository implementations
│       └── presentation/     # Screens, widgets, feature routes
├── inject/                   # DI setup (get_it + injectable)
└── shared/                   # Shared UI widgets

assets/
└── data/
    └── team.json             # Local team member data

test/
└── features/
    └── team/                 # Tests mirror lib/features/team layers
```

## Architecture Overview

```
Presentation (UI)  →  sends events, renders BLoC states
        ↓
Application (BLoC) →  orchestrates use cases
        ↓
Domain             →  entities, repository contracts, use cases
        ↓
Data               →  JSON datasource, models, repository implementations
```

**Dependency injection** wires everything together at startup via `configureDependencies()` in `main.dart`.

## App Behavior

1. On launch, the app shows a **loading indicator** while team data is loaded from `assets/data/team.json`.
2. A **2 second delay** in the local datasource simulates network latency.
3. Once loaded, all team members are displayed in a list.
4. Tapping the **trash icon** removes a member from the in memory list (the JSON file is not modified).
5. When the list is empty, an **empty state** message is shown.
6. If a profile image URL fails to load, **initials** are shown instead.

## Troubleshooting

### `GetIt: Object/factory with type X is not registered`

Dependency injection was not initialized or codegen is out of date.

```bash
dart run build_runner build --delete-conflicting-outputs
```

Ensure `configureDependencies()` is called in `main.dart` before `runApp()`.


### iOS build issues

```bash
cd ios
pod install
cd ..
flutter clean
flutter run
```

### Image load errors in the console

Some avatar URLs in `team.json` may be expired (HTTP 400/403). The app falls back to initials in the UI. Console warnings in debug mode are expected and do not affect functionality.

### Flutter / Dart version mismatch

Use Flutter **3.44.2** and Dart **3.12.2+**. With FVM:

```bash
fvm install
fvm use
fvm flutter pub get
```

## Useful Commands

| Command | Description |
|---------|-------------|
| `flutter pub get` | Install dependencies |
| `dart run build_runner build` | Regenerate injectable DI code |
| `flutter run` | Run the app in debug mode |
| `flutter test` | Run all tests |
| `flutter analyze` | Run static analysis |
| `flutter clean` | Clear build cache |
