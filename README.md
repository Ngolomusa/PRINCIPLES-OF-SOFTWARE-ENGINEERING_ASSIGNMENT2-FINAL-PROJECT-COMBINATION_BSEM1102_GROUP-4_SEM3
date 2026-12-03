# DSalone MediStock

A Flutter Android prototype for managing medicine inventory at a health facility. MediStock brings medicine registration, stock receiving, dispensing, inventory checks, and stock alerts into one mobile application.


## Features

- Dashboard with inventory summary and quick actions
- Medicine directory, registration, search, and medicine details
- Stock receiving with quantity, expiry date, reorder level, and supplier/source
- Medicine dispensing with recipient reference and insufficient-stock validation
- Inventory filters for low-stock and expiring medicines
- Received-stock and dispensing transaction records
- Named-route navigation, a bottom navigation bar, and a navigation drawer
- Form validation and reusable Flutter UI components

The app currently has 18 navigable destinations. Some are prototype or informational screens rather than complete data-backed workflows; see [Current limitations](#current-limitations).

## Screenshots

Add genuine screenshots from the Android emulator to a `screenshots/` directory, then link them here. Example:

```markdown
![MediStock dashboard](screenshots/01-dashboard.png)
```

## Tech stack

- Flutter and Dart
- Material Design widgets
- Android Studio and Android Emulator
- Shared in-memory `MediStockStore` for core inventory state

## Project structure

```text
medistock_app/
├── android/                       # Android application project
├── lib/
│   ├── main.dart                  # App entry point, theme, routes, navigation
│   ├── medi_stock_store.dart      # Shared inventory state and business logic
│   └── screens/                   # Application screens
├── test/                          # Tests, if present in this checkout
├── pubspec.yaml                   # Flutter package configuration
└── README.md
```

`medi_stock_store.dart` is directly inside `lib/`. Its import from `main.dart` should be:

```dart
import 'medi_stock_store.dart';
```

## Requirements

Install Flutter and Android Studio with the Android SDK and emulator tools. Start an Android emulator or connect a compatible Android device before running the app.

Check your Flutter setup and connected devices:

```bash
flutter doctor
flutter devices
```

## Run the app

From the project root—the directory containing `pubspec.yaml`—run:

```bash
flutter pub get
flutter run
```

To target a specific emulator, use its device ID from `flutter devices`, for example:

```bash
flutter run -d emulator-5554
```

The first Android build may take longer than later builds while Gradle downloads dependencies and platform artifacts.

To build a debug APK:

```bash
flutter build apk --debug
```

The APK is normally generated at:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

## Core workflows

1. **Register a medicine:** enter a unique medicine ID, name, category, and unit.
2. **Receive stock:** select a registered medicine and record the quantity, expiry date, reorder level, and supplier/source.
3. **Dispense medicine:** select a medicine, enter a positive quantity and recipient reference, then confirm. The app rejects quantities greater than the available stock.
4. **Review inventory:** search the medicine list, open medicine details, and filter for low stock or expiring items.
5. **Review transactions:** view received-stock and dispensing records created during the current app session.

## Verify the project

Run the following from the project root:

```bash
flutter analyze
flutter test
```

Then launch the app on an emulator and manually check navigation, form validation, stock receiving, dispensing, alerts, and transaction records. Only report test results that you have actually run and observed.


