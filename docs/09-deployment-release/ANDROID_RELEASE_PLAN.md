---
title: Android Release Plan
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - release
---

# Android Release Plan

## Purpose

Outlines the proposed path for building, verifying, signing, and releasing ASCEND on Android (Google Play / direct testing tracks). No release pipeline or signing keys exist yet.

## Initialized Android Configuration (Step 6 — `2026-12-25`)

| Setting | Configured Value | Notes |
| :--- | :--- | :--- |
| **Application ID / Namespace** | `com.ascend.fitness` | Provisional reverse-domain ID (`MainActivity.kt` moved to `com.ascend.fitness`) |
| **Display Name** | `ASCEND` | `android:label` in `android/app/src/main/AndroidManifest.xml` |
| **Version** | `0.1.0+1` | Pre-1.0 development version from `pubspec.yaml` |
| **`minSdk`** | `26` (Android 8.0) | Explicit choice over Flutter default `24` for cleaner Keystore, notification channels, and adaptive icons |
| **`compileSdk` / `targetSdk`** | `36` | Flutter `3.50.4` defaults (`Android SDK Platform 36`, `NDK 28.2.13676358`, `CMake 3.22.1`) |
| **JDK / Gradle** | JDK 17 (`Eclipse Adoptium 17.0.7`) / Gradle `9.5.0` | Set `JAVA_HOME` explicitly on Windows to avoid JDK 25 conflicts |
| **Debug Build Verification** | **Passed** | `flutter build apk --debug` built `build\app\outputs\flutter-apk\app-debug.apk` |
| **Remaining Environment Notes** | `cmdline-tools` absent | Flutter doctor still warns about `cmdline-tools` and adding `C:\src\flutter\bin` + `ANDROID_HOME` to User `PATH` |

## Proposed Release Stages

1. **Local Debug & Internal Testing:** Side-loaded / internal test builds on physical Android devices (including mid-range hardware and offline testing).
2. **Closed Testing Track:** Small invited tester group validating usability across ages ~12–65, backups/restores, notifications, widgets, and Smart Import.
3. **Open Beta (Optional):** Broader device/OEM compatibility testing (e.g., aggressive battery managers affecting local reminders).
4. **Production Staged Rollout:** Gradual rollout (e.g., 5% → 20% → 50% → 100%) watching for crash/ANR feedback supplied voluntarily by users or Play Console vitals.

## Key Android Technical & Store Preparation Items

- Confirm **minimum supported Android API level** and target SDK required by Google Play at release time.
- Configure release signing securely (Play App Signing + offline-backed upload keystore; **never commit keystores or passwords to Git**).
- Configure code shrinking/obfuscation carefully and test encrypted DB + reflection/serialization + widgets in **release mode**.
- Audit merged `AndroidManifest.xml` for least-privilege permissions (`POST_NOTIFICATIONS`, exact alarm review, check `INTERNET` presence).
- Configure `dataExtractionRules` / `backup_rules` so encrypted DB isn't backed up without its Keystore key.
- Complete Google Play **Data Safety**, **Content Rating / Age Rating**, **Health Apps Declaration** (verify applicability), **Privacy Policy URL**, and store assets — with **Legal Review Required**.
- Build and verify Android App Bundle (`.aab`).

## Related Documents

- [[IOS_RELEASE_PLAN]]
- [[RELEASE_CHECKLIST]]
- [[VERSIONING_STRATEGY]]
- [[PERMISSIONS]]
- [[LEGAL_REQUIREMENTS]]

## Open Questions

- Will ASCEND launch Android-first or simultaneously with iOS?
- What minimum Android API level balances hardware reach with modern Keystore/notification/widget APIs?
- Will an F-Droid / direct APK distribution option ever be considered alongside Google Play?
