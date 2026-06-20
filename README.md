# 🛒 Marketi App

A robust, corporate-grade **E-Commerce Mobile Application** developed using Flutter. This project focuses on executing clean code patterns, reactive state management, and real-time backend API integration with advanced data caching methodologies.

---

## 🚀 Architectural Pillars & Features

- **State Management (Cubit / BLoC):** Business logic is completely isolated from the UI layer to achieve highly predictable, performance-optimized reactive states.
- **Advanced Identity & Auth Flow:** Integrated complete validation loops, error handling mechanisms, and an asynchronous **Email Verification (OTP)** system.
- **Hybrid Storage & Session Security:** Implemented a unified caching framework leveraging standard storage alongside highly secure options for sensitive user credentials.
- **Enterprise-Grade Architecture:** Adheres to strict clean architecture folder structures separating data, presentation, and logic modules.
- **Real-time API Integration:** Powered by an optimized `Dio` HTTP client to communicate seamlessly with specialized REST endpoints (Auth, Products, Cart, Profile).
- **Global App Tracking:** Embedded a custom `AppObserver` to dynamically trace system workflows, state mutations, and debug events.

---

## 🔒 Deep Dive: Smart Cache Infrastructure

To handle dual-layer caching (Standard Configurations vs. Encrypted Tokens), the app utilizes a centralized `CacheHelper` configuration capable of dynamically resolving data types and enforcing advanced storage security:

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences _prefs;
  static const _storage = FlutterSecureStorage();

  static init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Enforces production-ready encryption for sensitive runtime tokens
  static Future<void> setSecureData({
    required String key,
    required String value,
  }) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> getSecureData({required String key}) async {
    return await _storage.read(key: key);
  }

  static Future<void> deleteSecureData({required String key}) async {
    return await _storage.delete(key: key);
  }

  static Future<void> deleteAllSecureData() async {
    return await _storage.deleteAll();
  }

  // Standard non-sensitive preference persistence handled dynamically...
  static Future<void> set({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    } else if (value is List<String>) {
      await _prefs.setStringList(key, value);
    } else {
      throw UnsupportedError('Unsupported Type');
    }
  }

  static String? getString({required String key}) => _prefs.getString(key);
  static bool? getBool({required String key}) => _prefs.getBool(key);
  static int? getInt({required String key}) => _prefs.getInt(key);
  static double? getDouble({required String key}) => _prefs.getDouble(key);
  static List<String>? getStringList({required String key}) => _prefs.getStringList(key);
  static Future<bool> delete({required String key}) async => await _prefs.remove(key);
  static Future<bool> clearAllData() async => await _prefs.clear();
}
📦 Codebase Structural Distribution
Plaintext
lib/
├── core/            # Network clients (Dio), secure configuration utilities, global constants
├── config/          # Application design themes, routing tables, localization, cache managers
├── features/        # Modular business functionality domains
│   ├── auth/        # Verification gates, SignUp, Dynamic Login validation inputs
│   ├── products/    # Grid views, data parsing repositories, real-time catalogue models
│   ├── cart/        # Quantity mathematical modifiers, multi-item tracking, price calculations
│   └── profile/     # Session statistics, account states, and cached secure user data
└── main.dart        # Core startup configurations and dynamic service bindings
⚙️ Quick Local Execution
Clone the Repository:

Bash
git clone [https://github.com/mohamed-shaban3/marketi_app.git](https://github.com/mohamed-shaban3/marketi_app.git)
Acquire Packages:

Bash
flutter pub get
Launch the Application:

Bash
flutter run
👨‍💻 Engineering & Architecture
Mohamed Shaban - GitHub: @mohamed-shaban3

Proudly finalized within the scope of the National Telecommunication Institute (NTI) Advanced Flutter Training Track.
