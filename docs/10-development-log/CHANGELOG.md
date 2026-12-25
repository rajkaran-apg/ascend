---
title: Changelog
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - log
---

# Changelog

## Purpose

Chronological record of verified changes to the ASCEND repository. Follows a clean *Keep a Changelog*-inspired format. Steps 2–13.5 remain **uncommitted** on branch `Raj` pending owner approval.

## [Unreleased]

### Changed / Hardened (2026-12-25 — Step 13.5 Stabilization & Repository Recovery)
- **Database Startup Recovery:** Added `DatabaseInitLoading`, `DatabaseFailure.isRetryable`, `DatabaseFailure.userFacingMessage`, and `DatabaseStartupStateNotifier.retry()` (invalidates `appDatabaseProvider` without deleting any existing DB or key). Updated `FoundationScreen` to render explicit loading, safe fail-closed error (with non-destructive reassurance and retry only when safe), and ready states. Added/updated widget & notifier tests in `app_startup_test.dart` and `app_router_test.dart`.
- **Argon2id Isolate Offload:** Moved `Argon2id` derivation (`19 MiB`, `2` iterations, `1` lane, `32 B`) in `ProfilePinService` to a pure top-level `Isolate.run(...)` worker so hashing/verification never blocks the main UI isolate. Preserved algorithm, salt, constant-time compare, and progressive cooldowns. Added production-parameter round-trip test in `profile_pin_service_test.dart`.
- **Android Release Signing:** Removed silent debug-signing fallback from `app/mobile/android/app/build.gradle.kts`; configured release signing from env vars (`ASCEND_KEYSTORE_PATH`, `ASCEND_STORE_PASSWORD`, `ASCEND_KEY_ALIAS`, `ASCEND_KEY_PASSWORD`) or untracked `android/key.properties` with an explicit Gradle failure on release tasks when unconfigured. Added `app/mobile/android/key.properties.example`.
- **iOS Privacy Manifest & Notices:** Added draft `app/mobile/ios/Runner/PrivacyInfo.xcprivacy` (not yet linked in Xcode `project.pbxproj` — **NOT TESTED** on Windows) and `THIRD_PARTY_NOTICES.md` based on `app/mobile/pubspec.lock`.
- **Launcher Icon Integration:** Copied existing Milestone 10 exported PNGs into `app/mobile/android/app/src/main/res/mipmap-*/` (20 PNGs + new `mipmap-anydpi-v26/ic_launcher.xml`) and `app/mobile/ios/Runner/Assets.xcassets/AppIcon.appiconset/` (15 PNGs). Preserved all master assets in `design/branding/`.
- **CI Quality Workflow:** Added `.github/workflows/flutter_ci.yml` (format check, `flutter analyze`, `flutter test`; no secrets or release automation; not yet executed remotely).
- **Documentation Reconciliation:** Reconciled `CURRENT_PROJECT_STATE.md`, `MILESTONE_TRACKER.md` (resolved duplicate `M14` rows), `CHANGELOG.md`, `KNOWN_ISSUES.md`, `OPEN_TECHNICAL_DECISIONS.md`, `obsidian/PROJECT_STATUS.md`, and outer vault card `Project/_notes/ASCEND App.md`. Added `STABILIZATION_REPORT_STEP_13_5.md`.

### Added (2026-12-25 — Steps 3–13, uncommitted)
- **Step 13 — Secure Multi-Profile Management:** Implemented `app/mobile/lib/features/profiles/` (`cryptography 2.9.0` `Argon2id` PIN lock + persistent cooldowns, `local_auth 3.0.4` biometric adapter, `FlutterFragmentActivity`, `NSFaceIDUsageDescription`, monotonic-token safe switching, background/restart lock, checkbox-gated delete dialog, 5 routes). *(29/29 tests reported prior to Step 13.5 edits; iOS `NOT TESTED`.)*
- **Step 12 — Production Database Foundation:** Implemented `drift 2.36.0`, `sqlite3mc 2.8.0` via build hook, `flutter_secure_storage 10.3.4` (`resetOnError: false`, `first_unlock_this_device`), 14-table schema `v1`, `DatabaseMigrationRunner`, 5 profile-scoped repositories, Android Auto Backup exclusion (`allowBackup="false"`, `data_extraction_rules.xml`, `full_backup_content.xml`).
- **Step 11 — Technical Feasibility Prototypes:** Built 6 isolated experiments in `tools/prototypes/` and `docs/02-architecture/TECHNICAL_FEASIBILITY_REPORT.md` (caught `resetOnError: true`, IFCT 2017 license restriction, and iOS 64-notification cap).
- **Step 10 — Brand Asset Production:** Created 92 original SVGs and 48 PNG exports, `assets/ASSET_MANIFEST.md`, and `design/branding/BRAND_ASSET_PREVIEW.html`.
- **Steps 7–9 — Brand System, UX Flows, Wireframes & High-Fi Mockups:** Authored Dark/Light WCAG-verified tokens, 60-screen inventory (`S-01`–`S-60`), wireframes, 14 mockup folders, and offline `PREVIEW_BOARD.html`.
- **Step 6 — Flutter App Init:** Installed Flutter `3.50.4` / Dart `3.14.4`, initialized `app/mobile/` (`com.ascend.fitness`, `minSdk 26`, iOS `15.0`) with `flutter_riverpod 3.5.0` and `go_router 18.2.1`.
- **Steps 3–5 — Governance, Architecture, ADRs & Git Config:** Established `AGENTS.md`, `.antigravity/`, 15 ADRs (`7` Accepted, `8` Proposed), `.gitignore`, `.gitattributes`, governance docs, and PR/Issue templates.

### Added (2026-12-25 — Step 2, uncommitted)
- Created foundational project documentation across `docs/00-project-overview/` through `docs/11-decisions/` and Obsidian notes inside `obsidian/`.

### Initialized (Step 1 — commit `94eeab7`)
- Initialized ASCEND repository directory structure (`app/`, `assets/`, `design/`, `docs/`, `legal/`, `obsidian/`, `tools/`, `.antigravity/`, `.github/`) with `.gitkeep` placeholders.

## Related Documents

- [[MILESTONE_TRACKER]]
- [[STABILIZATION_REPORT_STEP_13_5]]
- [[VERSIONING_STRATEGY]]
- [[PROJECT_STATUS]]
