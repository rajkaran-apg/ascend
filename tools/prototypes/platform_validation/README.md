# Step 11 Prototype — Platform Validation (`platform_validation/`)

## Purpose

Validate Android and iOS platform readiness, permissions, file picking, sandboxed storage, secure key storage (`flutter_secure_storage` v10/v11), local notifications, **home-screen widgets** (`home_widget` + native AppWidget/Glance & WidgetKit), PDF/printing/sharing, and lifecycle/background constraints — without modifying `app/mobile/`.

## Prerequisites & Setup

- Dart SDK `3.14.4` (`C:\src\flutter\bin\dart.bat`)
- Read-only inspection of `app/mobile/` (`pubspec.yaml`, `build.gradle.kts`, `AndroidManifest.xml`, `project.pbxproj`, `Info.plist`).

## Exact Execution Instructions

```powershell
C:\src\flutter\bin\dart.bat run "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\platform_validation\audit_platform_config.dart"
```

## Actual Audit Results (`2026-12-25`)

- `pubspec.yaml`: **FOUND** — Zero prototype dependencies leaked (`NONE (Clean)`).
- `android/app/build.gradle.kts`: `namespace = "com.ascend.fitness"`, `applicationId = "com.ascend.fitness"`, `minSdk = 26`, `compileSdk = flutter.compileSdkVersion` (`36`), `targetSdk = flutter.targetSdkVersion` (`36`).
- `android/app/src/main/AndroidManifest.xml`: **FOUND** — Explicit permissions: **`NONE`** (minimal baseline; debug manifest automatically adds `INTERNET` for hot reload — release merged manifest must be inspected later!).
- `ios/Runner.xcodeproj/project.pbxproj`: `IPHONEOS_DEPLOYMENT_TARGET = 15.0`, `PRODUCT_BUNDLE_IDENTIFIER = {com.ascend.fitness, com.ascend.fitness.RunnerTests}`.
- `ios/Runner/Info.plist`: **FOUND**.
- `ios/Runner/PrivacyInfo.xcprivacy`: **`[MISSING]`** — Must be authored before App Store submission (Required Reason APIs for Flutter + plugins).

## Cross-Platform Capability & Risk Matrix

| Capability | Android Approach & Constraints | iOS Approach & Constraints | Status |
| :--- | :--- | :--- | :--- |
| **Secure Key Storage (`flutter_secure_storage` v10/v11)** | **CRITICAL FINDING:** `encryptedSharedPreferences` is **deprecated/removed** in v10/v11 (uses native RSA-OAEP + AES-GCM Keystore ciphers; `minSdk >= 23`, ASCEND uses `26`). **`resetOnError` now defaults to `true`** — **MUST override to `resetOnError: false` for the DB DEK** so a transient Keystore glitch never silently wipes the user's database! | Keychain (`afterFirstUnlockThisDeviceOnly`). Keychain items survive uninstall/reinstall while `ascend.db` is deleted — handle orphaned key detection on fresh launch. | Android: **Researched (Risk Caught)** / iOS: **`NOT TESTED`** |
| **File Picking (`file_picker`)** | Scoped Storage Access Framework (`SAF`) / Photo Picker — zero `MANAGE_EXTERNAL_STORAGE` or broad media permissions needed. | `UIDocumentPickerViewController` / `PHPickerViewController`. Copy security-scoped URL into app-private temp cache before parsing. | Researched (No device spike yet) |
| **Local Storage & OS Backup Exclusion** | App-private `filesDir` for `ascend.db`, `cacheDir` for temp files. **Must add `dataExtractionRules` (API 31+) & `fullBackupContent`** excluding DB/temp files (Keystore DEK is non-transferable!). | Set `NSURLIsExcludedFromBackupKey` on DB & temp dirs (iCloud backup won't carry device-bound Keychain DEK if device-only). | **Action Required at Integration** |
| **Home-Screen Widgets (`home_widget`)** | Native Kotlin `AppWidgetProvider` / Jetpack Glance + app-private `SharedPreferences` non-sensitive snapshot. Keep lock-aware & wallpaper-legible. | Native Swift `WidgetKit` extension + **App Group** `UserDefaults` suite. Strict OS timeline budget; **cannot** build/sign on Windows! | Android: **Feasible (Native Kotlin required)** / iOS: **`NOT TESTED` (Requires macOS/Xcode)** |
| **PDF / Print / Share (`pdf`, `printing`, `share_plus`)** | Pure Dart PDF generation + Android print/share sheet. Must bundle Unicode TTF fonts (e.g., Devanagari if Hindi enabled — adds binary size). | Same Dart `pdf` engine + `UIActivityViewController`. | Researched (`PASS` in design; font size check TBD) |
| **Local Notifications** | See `tools/prototypes/notifications/README.md`. `POST_NOTIFICATIONS` + `BOOT_COMPLETED` + inexact default. | Hard **64 pending notification** limit across all profiles. | **`PARTIAL`** (iOS `NOT TESTED`) |
| **Merged Manifest / Zero-Network Audit** | Debug builds inject `INTERNET` for Dart VM. Verify release merged manifest explicitly strips `INTERNET` if pure-offline claim is made (especially check ML Kit / plugins!). | No `NSAppTransportSecurity` exceptions; check Privacy Manifest (`PrivacyInfo.xcprivacy`). | **Pending Plugin Integration** |
| **Lifecycle & Process Death** | Auto-save active workout sets on `paused`/`detached`; optional `FLAG_SECURE` for locked profiles. | Blur overlay in app switcher when locked; no reliable continuous background polling. | Design Validated |
| **Host Toolchain** | Flutter `3.50.4`, Dart `3.14.4`, JDK 17 (`JAVA_HOME`), Android SDK `36` + NDK `28.2.13676358` + CMake `3.22.1`, AVD `Medium_Phone_API_37.0`. Note: `cmdline-tools` missing (`flutter doctor` warning). | **No macOS / No Xcode** — zero native iOS compilation, signing, Keychain runtime, or WidgetKit tests possible locally. | Android: **Ready** / iOS: **`NOT TESTED`** |

## Known Limitations

- All iOS build, signing, simulator, Keychain runtime, and `WidgetKit` items are **`NOT TESTED`** on this Windows host.
- `android/app/src/main/res/xml/data_extraction_rules.xml` and `ios/Runner/PrivacyInfo.xcprivacy` are not yet added because `app/mobile/` remains untouched foundation code in Step 11.

## Conclusion

**`PARTIAL`** — Read-only config audit passed (`minSdk 26`, iOS `15.0`, zero leaked deps, zero extra permissions), and critical real-world pitfalls (`flutter_secure_storage` v11 `resetOnError: true` default, deprecated `encryptedSharedPreferences`, missing `PrivacyInfo.xcprivacy`, Android Auto Backup exclusion, iOS 64-alert cap, macOS/Xcode requirement for WidgetKit) were identified and documented. Native Android emulator/device and iOS runtime tests remain **`NOT TESTED`**.
