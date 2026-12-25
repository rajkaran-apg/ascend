---
title: iOS Platform Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# iOS Platform Architecture

## Purpose

Documents iOS-specific architecture, OS constraints, `WidgetKit`/Keychain rules, privacy manifest requirements, and macOS/Xcode build dependencies.

## Platform Decisions & Constraints

| Area | Proposed Approach / Constraint | Verification Needed |
| :--- | :--- | :--- |
| **Minimum iOS Version** | **Proposed: iOS 15.0 or iOS 16.0** (compatible with modern Swift `WidgetKit`, `SwiftUI` widgets, `flutter_secure_storage`, and target Flutter stable) | Confirm plugin compatibility matrix in Step 5 (`OTD-007`) |
| **Notifications** | `UNUserNotificationCenter` via `flutter_local_notifications`; note iOS hard cap of **64 pending scheduled local notifications** per app! Use rotating/repeating calendar triggers wisely across profiles | Do **not** schedule unbounded hourly alerts across 5 profiles; prioritize smart daily/repeating schedules |
| **Home-Screen Widgets** | Native Swift `WidgetKit` extension sharing minimal non-sensitive snapshot via an **App Group** `UserDefaults` suite (`home_widget` bridge) | WidgetKit enforces OS timeline budgets — never promise real-time tick-by-tick updates |
| **Background Refresh** | iOS heavily throttles background tasks (`BGAppRefreshTask`). Rely on foreground saves, OS local notifications, and widget timeline reloads on app mutations | Do not design features requiring guaranteed background polling |
| **Keychain Storage** | `flutter_secure_storage` using `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` (verify exact accessibility class for widget/background safety; keep DB key device-only so it does not silently migrate mismatched) | Note iOS Keychain items can survive app **uninstall/reinstall** — handle orphaned key vs. fresh DB cleanly on first launch! |
| **File Access** | Scoped `UIDocumentPickerViewController` / `PHPickerViewController` (`file_picker`). Support Save-to-Files & `share_plus` share sheet | Verify security-scoped URL copying into app-private temp cache |
| **Backup Exclusion** | Set `NSURLIsExcludedFromBackupKey` on temp caches, Smart Import staging, and (per `ADR-009`) the device-key-bound encrypted DB if excluded from iCloud device backup | Confirm Apple backup-exclusion review expectations |
| **Privacy Manifest** | Ship accurate `PrivacyInfo.xcprivacy` covering Required Reason APIs (file timestamps, `UserDefaults`, disk space, etc.) from Flutter and all plugins | Required for App Store submission |
| **App Lifecycle** | Handle `inactive`/`background` transitions: auto-save active workout sets, apply optional blur overlay in app switcher when locked | Test VoiceOver, Dynamic Type & dark/light appearance |
| **Encryption Export** | Complete App Store export-compliance declaration accurately given local SQLite + AEAD backup encryption | Legal/App Store review required |

## Build & Signing Requirement (Critical Constraint)

- **macOS + Xcode required:** Native iOS compilation, CocoaPods/SwiftPM resolution, `WidgetKit` extension builds, code signing, provisioning profiles, `TestFlight`, and App Store submissions **cannot** run natively on Windows. Plan either local macOS access or macOS CI runners before iOS build/release milestones (`KI-001`, `OTD-017`).

## Related Documents

- [[ANDROID_PLATFORM_ARCHITECTURE]]
- [[PLATFORM_INTEGRATION]]
- [[IOS_RELEASE_PLAN]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
