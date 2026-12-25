---
title: iOS Release Plan
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - release
---

# iOS Release Plan

## Purpose

Outlines the proposed path for building, verifying, signing, and releasing ASCEND on iOS (TestFlight & Apple App Store). Note that iOS builds/signing require macOS/Xcode infrastructure (or compliant CI).

## Initialized iOS Configuration (Step 6 — `2026-12-25`)

| Setting | Configured Value | Notes |
| :--- | :--- | :--- |
| **Bundle Identifier** | `com.ascend.fitness` | Provisional; `RunnerTests`: `com.ascend.fitness.RunnerTests` |
| **Display Name** | `ASCEND` | `CFBundleDisplayName` in `ios/Runner/Info.plist` |
| **Deployment Target** | `iOS 15.0` | Flutter `3.50.4` default (`IPHONEOS_DEPLOYMENT_TARGET = 15.0`) |
| **Native Build Validation** | **Not Executed** | Windows host — macOS and Xcode are required for iOS compilation, signing, and simulator testing |

## Proposed Release Stages

1. **Simulator & Local Device Testing:** Verify core offline flows, Keychain persistence, Dynamic Type, VoiceOver, and dark/light themes.
2. **TestFlight Internal & External Beta:** Validate real-device notifications, `WidgetKit` widgets, Smart Import memory limits, PDF/CSV sharing, and backup/restore.
3. **App Store Submission & Review:** Submit with accurate review notes (explaining offline-first behavior, no mandatory login, original character IP, non-medical disclaimers).
4. **Phased Release:** Use App Store phased release to roll out updates safely.

## Key iOS Technical & Store Preparation Items

- Confirm **minimum supported iOS version** compatible with target Flutter/plugin/WidgetKit versions.
- Provision Apple Developer certificates, App ID, App Groups (if needed for `WidgetKit`), and Keychain entitlements securely.
- Review **Apple Privacy Manifest (`PrivacyInfo.xcprivacy`)** and Required Reason APIs used by Flutter and plugins.
- Complete **App Store App Privacy** label accurately based on audited production bundle.
- Prepare **Encryption / Export Compliance** answers honestly given local SQLite/backup encryption (*Legal Review Required*).
- Audit `Info.plist` usage descriptions (Photo Library / Face ID / Notifications) with plain-language explanations.
- Verify `isExcludedFromBackup` attributes on temporary caches and incompatible DB files.
- Verify App Store Health/Fitness disclaimer and age-rating requirements (*Legal Review Required*).

## Related Documents

- [[ANDROID_RELEASE_PLAN]]
- [[RELEASE_CHECKLIST]]
- [[VERSIONING_STRATEGY]]
- [[PERMISSIONS]]
- [[LEGAL_REQUIREMENTS]]

## Open Questions

- How will macOS/Xcode build access be provisioned (local Mac vs. CI macOS runners) since current development is on Windows?
- Should v1.0 launch on Android first while iOS signing/macOS build pipeline is finalized?
