---
title: Android Platform Architecture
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

# Android Platform Architecture

## Purpose

Documents Android-specific architecture, OS constraints, security integrations, and release considerations distinguishing shared Flutter code from native Android behavior.

## Platform Decisions & Constraints

| Area | Proposed Approach / Constraint | Verification Needed |
| :--- | :--- | :--- |
| **Minimum SDK (`minSdk`)** | **Proposed: API 24 (Android 7.0)** or **API 26 (Android 8.0)** — API 26 simplifies notification channels & Keystore consistency while covering the vast majority of modern devices | Confirm in `ADR-010` / Play reach check at Step 5 |
| **Permissions** | Just-in-time `POST_NOTIFICATIONS` (API 33+); scoped `SAF` / Photo Picker (no `MANAGE_EXTERNAL_STORAGE`); optional `USE_BIOMETRIC`; audit merged manifest for `INTERNET` removal in release | Inspect merged release `AndroidManifest.xml` |
| **Notifications** | `flutter_local_notifications` with distinct channels (hydration, workouts, recovery, reflection, timer); register `BOOT_COMPLETED` receiver to reschedule after reboot | OEM battery managers (Xiaomi/Samsung/OnePlus) may delay or drop reminders — document honestly; never promise exact delivery |
| **Exact Alarms** | Default to **inexact** scheduled reminders to stay Play-policy compliant and battery friendly; evaluate `SCHEDULE_EXACT_ALARM` / `USE_EXACT_ALARM` carefully before requesting for workout rest timers | Play policy review (`OTD-009`) |
| **App Widgets** | Native Kotlin `AppWidgetProvider` / Jetpack Glance bridged via `home_widget` using app-private `SharedPreferences` snapshot (non-sensitive only, lock-aware) | Test dark/light wallpaper legibility & resize behavior |
| **Background Execution** | Avoid persistent background services. Use OS notification scheduling, widget update pushes on app mutations, and foreground isolates only for active Smart Import/export | Test Doze mode & process death |
| **Database & Storage** | Encrypted SQLite (`sqlite3mc`) inside app-private files dir (`getApplicationSupportDirectory()` / `getApplicationDocumentsDirectory()`); temp files inside `cacheDir` | Test release R8/ProGuard build carefully |
| **Secure Key Storage** | `flutter_secure_storage` using Android Keystore (AES-GCM / RSA wrapping; StrongBox/TEE when available, fallback handled gracefully) | Test biometric invalidation & reinstall behavior |
| **Backup Behavior** | Configure `dataExtractionRules` (API 31+) & `fullBackupContent` (older) to **exclude** the encrypted DB and temp caches from Auto Backup (because Keystore keys are non-transferable and would leave unreadable DBs) — rely on user-initiated encrypted backups | Verify on real device backup/restore test |
| **App Lifecycle** | Handle `paused`/`detached` (auto-save active workout sets, optional lock timeout on resume, optional `FLAG_SECURE` screen-capture/app-switcher privacy when locked) | Test process death & restore |

## Build Environment Note

- Android debug/release builds, Gradle checks, and emulator/device testing run natively on the current **Windows** development environment (once Flutter/Android SDK are configured in Step 5+).

## Related Documents

- [[IOS_PLATFORM_ARCHITECTURE]]
- [[PLATFORM_INTEGRATION]]
- [[ANDROID_RELEASE_PLAN]]
- [[PERMISSIONS]]
- [[LOCAL_STORAGE_SECURITY]]
