# DSalone MediStock

**DSalone MediStock** is a mobile and cross-platform inventory management system designed for health facilities. Built with **Flutter** and integrated with **Supabase**, MediStock simplifies medicine registration, stock receiving, dispensing, inventory audits, expiry monitoring, and transaction tracking.

---

## 🚀 Features

- **Dashboard & Summary**: Real-time overview of total medicines, low-stock items, expiring items, and total dispensed units.
- **Medicine Directory**: Register, view, edit, search, and manage medicine master data (name, category, dosage unit).
- **Stock Receiving**: Record incoming batches with quantity, expiration date, reorder thresholds, and supplier/source details.
- **Medicine Dispensing**: Dispense medicine with recipient tracking, stock level validation, and expired item prevention.
- **Stock Adjustments**: Log adjustments for damaged, expired, or lost stock with audit reasons.
- **Real-Time Alerts & Reports**:
  - **Low Stock Alert**: Highlight items below reorder thresholds.
  - **Expiry Tracker**: Monitor items expiring soon or already expired.
  - **Dispensing Records**: Comprehensive history of all dispensing transactions.
- **Cloud Backend Integration**: Persistent storage and remote data sync via **Supabase**.
- **User Interface**: Material 3 design, customized health-themed palette, splash screen, login screen, navigation drawer, and bottom navigation bar.

---

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) (Dart SDK ^3.0.0)
- **Backend & Database**: [Supabase Flutter SDK](https://pub.dev/packages/supabase_flutter)
- **UI Components**: Material 3 Design
- **Platform Support**: Android, iOS, Web, Windows, macOS, Linux

---

## 📁 Project Structure

```text
medistock_complete/
├── android/                   # Native Android config & Gradle settings
├── assets/                    # App assets (images, logos)
│   └── images/
│       └── logo.png
├── ios/                       # Native iOS project files
├── lib/                       # Main Dart source code
│   ├── main.dart              # Entry point, Supabase init, and route configuration
│   ├── constants/             # App constants, routes, theme, strings, and Supabase config
│   │   ├── app_colors.dart
│   │   ├── app_routes.dart
│   │   ├── app_strings.dart
│   │   ├── app_theme.dart
│   │   └── supabase_config.dart
│   ├── models/                # Data models
│   │   ├── dispensing_record.dart
│   │   ├── medicine.dart
│   │   └── stock_item.dart
│   ├── screens/               # Application screens
│   │   ├── about_screen.dart
│   │   ├── current_stock_screen.dart
│   │   ├── dispense_screen.dart
│   │   ├── dispensing_records_screen.dart
│   │   ├── edit_medicine_screen.dart
│   │   ├── expiry_alert_screen.dart
│   │   ├── help_screen.dart
│   │   ├── home_screen.dart
│   │   ├── login_screen.dart
│   │   ├── low_stock_screen.dart
│   │   ├── medicine_detail_screen.dart
│   │   ├── medicine_list_screen.dart
│   │   ├── notifications_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── receive_stock_screen.dart
│   │   ├── register_medicine_screen.dart
│   │   ├── reports_screen.dart
│   │   ├── settings_screen.dart
│   │   ├── splash_screen.dart
│   │   └── stock_adjustment_screen.dart
│   ├── services/              # Business logic & Supabase database service
│   │   └── stock_service.dart
│   ├── utils/                 # Utility functions (date formatting, etc.)
│   │   └── date_utils.dart
│   └── widgets/               # Reusable UI widgets
│       ├── app_logo.dart
│       ├── custom_button.dart
│       ├── info_row.dart
│       ├── medicine_card.dart
│       └── summary_card.dart
├── test/                      # Widget and unit tests
│   └── widget_test.dart
├── pubspec.yaml               # Flutter package & dependency definitions
└── README.md                  # Project documentation
```

---

## ⚙️ Prerequisites

Ensure you have the following installed on your development machine:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.0.0 or higher)
- [Android Studio](https://developer.android.com/studio) or VS Code with Flutter & Dart plugins
- Android Emulator, iOS Simulator, or a connected physical device

---

## 🏃 Getting Started

1. **Clone or navigate to the repository directory**:
   ```bash
   cd medistock_complete
   ```

2. **Fetch dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify setup**:
   ```bash
   flutter doctor
   ```

4. **Run the application**:
   ```bash
   flutter run
   ```

5. **Build for Android** (Debug APK):
   ```bash
   flutter build apk --debug
   ```

---

## 🧪 Testing & Code Quality

Run static analysis to check for issues:
```bash
flutter analyze
```

Run widget and unit tests:
```bash
flutter test
```

---

## 📄 License

This project is proprietary software for internal health facility stock tracking.
