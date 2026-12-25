---
title: Architecture Testing Strategy
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
  - architecture
  - step-4
---

# Architecture Testing Strategy

## Purpose

Maps ASCEND's 14 required test categories to architectural layers and defines **mandatory pre-release coverage** gates before any v1.0 release. *(No tests exist yet — design only.)*

## Full 14-Category Test Matrix

| # | Test Category | Target Layer | Mandatory Before Release? | Primary Verification Focus |
| :- | :--- | :--- | :--- | :--- |
| 1 | **Unit Tests** | Pure `domain/` + `core/helpers/` | **Yes (Mandatory)** | Nutrition math, unit conversions, `NULL`/unknown preservation, safe hydration caps, workout rules, rest-day streaks, tie-breakers |
| 2 | **Repository Tests** | `features/*/data/` | **Yes (Mandatory)** | CRUD fidelity, planned vs. actual separation, snapshots on catalog edits, scoped reads |
| 3 | **Database Tests** | `core/database/` (real SQLite + `sqlite3mc`) | **Yes (Mandatory)** | `PRAGMA foreign_keys = ON`, `CHECK` constraints, `ON DELETE CASCADE`, encrypted open/reopen, wrong key fails closed |
| 4 | **Migration Tests** | `core/database/` | **Yes (Mandatory)** | Every shipped `schemaVersion → latest` upgrade on seeded encrypted DBs with zero data loss |
| 5 | **Provider Tests** | Riverpod `ProviderContainer` | **Yes (Mandatory)** | `AsyncValue` states, profile-switch invalidation, revision triggers, auto-dispose |
| 6 | **Widget Tests** | `features/*/presentation/` + `shared/components/` | **Yes (Mandatory)** | Dark/light parity, font scaling, semantics, non-color cues, empty/loading/error states, destructive confirmations |
| 7 | **Integration Tests** | End-to-end app flows | **Yes (Mandatory)** | Onboarding → log → edit → report → export → backup/restore round-trip |
| 8 | **Offline Tests** | Physical devices in Airplane Mode | **Yes (Mandatory)** | 100% core flows offline, zero error dialogs, zero unexpected uploads on reconnect |
| 9 | **Profile Isolation Tests** | DB + Repos + Providers + League + Cleanup | **Yes (Mandatory)** | Zero cross-profile reads/edits/deletes (incl. forged IDs), League privacy fence, deletion wipes orphans/notifs/widgets |
| 10 | **Security Tests** | Crypto, Keystore/Keychain, Manifest, Logs | **Yes (Mandatory)** | Raw DB unreadable without DEK, zero hardcoded keys, tampered backup rejected, CSV injection escaped, merged release manifest audit |
| 11 | **Import Validation Tests** | `features/smart_import/` | **Yes (Mandatory)** | Valid + malformed + zip-bomb + huge image + low-confidence fixtures; zero silent invention; temp cleanup on cancel/approve |
| 12 | **Historical Recalculation Tests** | Cross-pillar domain + DB + reports | **Yes (Mandatory)** | Editing past meal/water/workout/sleep updates daily/weekly/monthly reports, calendar, achievements, and Local League accurately |
| 13 | **Android Platform Tests** | Real Android devices (incl. mid-range) | **Yes (Mandatory for Android)** | Keystore, R8 release build, `POST_NOTIFICATIONS`, reboot reschedule, Doze behavior, Auto Backup exclusion, widgets, TalkBack |
| 14 | **iOS Platform Tests** | Real iOS devices (requires macOS/Xcode) | **Yes (Mandatory for iOS)** | Keychain reinstall handling, 64-notif limit, `WidgetKit` App Group, `NSURLIsExcludedFromBackupKey`, Privacy Manifest, Dynamic Type, VoiceOver |

## Execution Policy (Step 5+)

- **Every PR:** Unit + Repository + Provider + impacted Widget tests + `flutter analyze`.
- **Pre-merge on DB/Security/Import changes:** DB (`sqlite3mc`), Migration, Profile Isolation, Import Validation, and Historical Recalculation tests.
- **Pre-release gate:** All 14 categories including real-device Offline, Security/manifest audit, Android release, and iOS release (when iOS ships).

## Related Documents

- [[TESTING_STRATEGY]]
- [[UNIT_TESTING]]
- [[WIDGET_TESTING]]
- [[INTEGRATION_TESTING]]
- [[OFFLINE_TESTING]]
- [[SECURITY_TESTING]]
- [[PROFILE_DATA_ISOLATION]]
