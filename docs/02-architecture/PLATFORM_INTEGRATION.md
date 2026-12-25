---
title: Platform Integration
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

# Platform Integration

## Purpose

Draws a clean line between **shared Flutter/Dart code** and **platform-specific native adapters** (`core/platform/`) so domain and UI layers stay portable, mockable, and clean.

## Shared vs. Native Boundary

| Capability | Shared Flutter / Dart | Android-Specific | iOS-Specific | Abstraction (`core/`) |
| :--- | :--- | :--- | :--- | :--- |
| **UI, Themes & Navigation** | Screens, semantic dark/light tokens, GoRouter, charts, accessibility | System bar contrast, predictive back | Safe areas, swipe-back, Dynamic Type | Flutter framework |
| **Domain Logic & Rules** | Nutrition, hydration caps, workouts, calendar, streaks, league tie-breakers, Smart Import parser | None | None | Pure Dart `domain/` |
| **Database & Crypto** | Drift queries, migrations, AEAD/Argon2id orchestration | `sqlite3mc` native lib + Android Keystore | `sqlite3mc` native lib + Apple Keychain | `core/database/`, `core/security/` |
| **Local Notifications** | Scheduling rules, quiet hours, copy, per-profile registry | Channels, `POST_NOTIFICATIONS`, reboot receiver, alarm policy | `UNUserNotificationCenter`, 64-pending-limit budgeting | `core/notifications/` (`NotificationService`) |
| **Home-Screen Widgets** | Minimal non-sensitive snapshot builder & privacy mask logic | Kotlin `AppWidgetProvider` / Glance + `SharedPreferences` | Swift `WidgetKit` + App Group `UserDefaults` | `core/platform/` (`WidgetSyncService`) |
| **Biometrics** | Lock state machine, PIN fallback & cooldown | `BiometricPrompt` | `LocalAuthentication` (Face ID / Touch ID) | `core/security/` (`AuthLockService`) |
| **File Pick / Save / Share** | Format validation, PDF/CSV generation, export previews | `SAF` / Photo Picker, share intent | `UIDocumentPicker` / `PHPicker`, share sheet | `core/file_system/`, `core/platform/` |
| **OCR (Tier 3, Proposed)** | Draft structuring & confidence flagging | ML Kit bundled model (verify terms & ABI size) | ML Kit / evaluate Apple Vision native alt | `features/smart_import/` (`OcrEngine`) |
| **App-Switcher Privacy** | Lock timeout tracking | `FLAG_SECURE` when locked (optional toggle) | Blur overlay snapshot on `inactive` | `core/platform/` (`PrivacyShieldService`) |

## Integration Principles

- **Interface first:** Feature code depends on abstract Dart interfaces, never directly on static plugin methods — enabling deterministic unit/widget testing.
- **Honest capability degradation:** When a device lacks biometrics, denies notifications, or throttles widgets, ASCEND continues functioning cleanly offline with clear plain-language status.
- **Minimal custom native code:** Prefer maintained plugins behind thin adapters; write custom Kotlin/Swift only where required (e.g., widget UI extensions, `FLAG_SECURE` / privacy blur).

## Related Documents

- [[ANDROID_PLATFORM_ARCHITECTURE]]
- [[IOS_PLATFORM_ARCHITECTURE]]
- [[APPLICATION_ARCHITECTURE]]
- [[DEPENDENCY_RULES]]
