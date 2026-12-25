---
title: Known Issues
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - log
---

# Known Issues

## Purpose

Tracks known engineering limitations, documentation/tooling constraints, security/legal blockers, and unresolved items honestly.

## Current Issues & Risks

| ID | Category | Description | Status | Mitigation / Next Step |
| :--- | :--- | :--- | :--- | :--- |
| `KI-001` | **Platform / Build** | Current development environment is Windows; native iOS compilation, signing, Keychain, Face ID/Touch ID, `PrivacyInfo.xcprivacy` target wiring, `WidgetKit`, and App Store builds require macOS/Xcode access (or macOS CI). | Open | Plan macOS build path before iOS testing/release (see [[IOS_RELEASE_PLAN]]) |
| `KI-002` | **Vault Metadata** | Outer vault note `Project/_notes/ASCEND App.md` was stale (pre-Step-1 summary). | **Resolved (Step 13.5)** | Updated to reflect Step 13.5 status |
| `KI-003` | **Unvalidated Stack / Hardware** | Step 11 validated `sqlite3mc` + `drift` (desktop), pure-Dart `TXT/CSV/XLSX/DOCX`, `FTS5` 10k search, notification sim, and `.ascendbak` (`Argon2id` + `AES-256-GCM`). Remaining: Android R8 release APK build of `sqlite3mc` hooks, mid-range Android `Argon2id` isolate timing, native `pdfrx`/ML Kit spike, and real-device notification/biometric delivery. | Open (Reduced) | Run focused Android device spikes in M14 (see [[TECHNICAL_FEASIBILITY_REPORT]]) |
| `KI-004` | **Legal Pending** | No qualified legal review has occurred yet for DPDP, child safety (12–17), disclaimers, policies, ML Kit SDK terms, or trademark clearance for **ASCEND**. `legal/` is empty. | Open (Release Blocker) | Complete professional legal review before public launch |
| `KI-005` | **Assets / Datasets / Licenses** | IFCT 2017 (ICMR–NIN) lacks an open redistribution license (All Rights Reserved). Draft `THIRD_PARTY_NOTICES.md` created in Step 13.5, but upstream `LICENSE` files inside pub cache were not directly inspected. Anime portraits & bundled OFL font binaries remain pending. | Open (Reduced) | Commit to USDA CC0 + curated `ESTIMATED` Indian staples (or obtain written IFCT permission); verify exact upstream licenses before release |
| `KI-006` | **Security / Keystore Default** | `flutter_secure_storage` v10/v11 removes `encryptedSharedPreferences` and defaults `resetOnError: true`. | **Mitigated (Step 12)** | Explicitly set `resetOnError: false` in `FlutterSecureKeyStore`; still verify on real Android hardware |
| `KI-007` | **iOS Notification Cap** | `5` profiles × `16` reminders = `80` triggers exceeds iOS's hard `64` pending notification cap. | Open (Medium) | Schedule active profile only or compact rolling reminders on iOS before M15 notifications |
| `KI-008` | **Pre-Release Native Config** | Android `data_extraction_rules.xml` & `full_backup_content.xml` were added in Step 12. Draft `ios/Runner/PrivacyInfo.xcprivacy` was added in Step 13.5, **but is NOT yet added to Xcode's `Runner` target (`project.pbxproj`) nor linted with `plutil`**. | Open (iOS Pre-Release) | Add to `Runner` target and verify Privacy Report in Xcode on macOS |
| `KI-009` | **CI Remote Run Pending** | `.github/workflows/flutter_ci.yml` was added in Step 13.5 and mirrors verified local checks (`dart format`, `flutter analyze`, `flutter test` — `34/34 passed`, Android debug APK built `75.4s`), **but has not yet executed on GitHub**. | Open (Low) | Verify CI run on first pushed PR/commit after owner approves Git commits |
| `KI-010` | **Uncommitted Git Tree** | Steps 2–13.5 were committed across `3bfe859`..`dcc112a` on branch `Raj` (not pushed). **Step 14 changes are currently uncommitted** pending owner review. | Open (Low — Commit After Review) | Review & commit Step 14 cleanly when ready |
| `KI-011` | **Native Notification Plugin Pending** | `AppDatabase.migration.onUpgrade` is now **wired and verified for `v1 → v2`** (`hydration_goal_history` & `hydration_reminder_settings`). Remaining: wire `LocalNotificationGateway` to a native OS notification plugin (`flutter_local_notifications` w/ Android desugaring/`POST_NOTIFICATIONS`/boot receiver + iOS `UNUserNotificationCenter`). | Open (Medium — Native Alerts) | Approve package, add desugaring & test on real Android/iOS devices |
| `KI-012` | **Wall-Clock PIN Cooldown** | `ProfilePinService` cooldowns use `DateTime.now()`, which an offline user could bypass by advancing the device clock. | Open (Low — Offline Trade-off) | Document limitation honestly; short PIN remains a local privacy lock gate, not separate DB encryption |
| `KI-013` | **Smart Import Parser Bug** | Prototype regex matched `"some scoop"` without requiring a leading numeric quantity. | Open (Low — Pre-M16) | Enforce `<number> + <unit>` before production Smart Import |
| `KI-014` | **Assets Not Yet Bundled in Flutter** | Launcher icons were copied into Android/iOS in Step 13.5, but SVG/UI assets in `assets/` are not yet listed under `flutter: assets:` in `app/mobile/pubspec.yaml`. | Open (Low — M15 UI) | Declare only needed asset subdirectories in `pubspec.yaml` when feature UI lands |

## Related Documents

- [[STABILIZATION_REPORT_STEP_13_5]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[LEGAL_REQUIREMENTS]]
- [[MILESTONE_TRACKER]]
- [[PROJECT_STATUS]]
