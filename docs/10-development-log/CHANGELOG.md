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

### Added (2026-12-25 — Step 16 Hydration Tracking & Smart Reminder System, uncommitted)
- Upgraded encrypted Drift schema from **`v1` → `v2`** (`hydration_goal_history`, `hydration_reminder_settings`) with tested forward `onUpgrade` migration + backfill + `PRAGMA foreign_key_check;`. Regenerated `app_database.g.dart`.
- Implemented Clean Architecture Hydration module (`lib/core/notifications/local_notification_gateway.dart`, `lib/features/hydration/domain/`, `data/`, `presentation/`) with quick-add presets, custom add/edit sheet w/ time picker & unit selector (`ml`/`oz`), delete, date navigation, 7d/30d history summaries keeping missing days distinct from zero, effective-date goal tracking, gentle non-medical goal notices, and calm local reminder planner (quiet hours, weekdays, goal-reached cutoff, TZ offset detection, deterministic ID buckets, iOS `64`-cap guard).
- Wired `/hydration` to `HydrationScreen`, added quick `+250 ml` action & effective-goal lookup on Home Dashboard, and cancelled reminder schedules on profile deletion.
- Added `test/unit/hydration_domain_and_repo_test.dart` (incl. `v1 → v2` encrypted migration test) and `test/widget/hydration_screen_test.dart`.
- Added `docs/05-features/HOME_HYDRATION_IMPLEMENTATION.md`. *(Native OS background delivery via `flutter_local_notifications` remains pending package approval & device/Xcode testing — honestly indicated in UI.)*

### Added (2026-12-25 — Step 15 Home Dashboard & Core Navigation, uncommitted)
- Implemented Clean Architecture Home Dashboard (`lib/features/home/domain/dashboard_models.dart`, `data/drift_dashboard_repository.dart`, `presentation/dashboard_providers.dart`, `presentation/home_dashboard_screen.dart`, `presentation/widgets/dashboard_components.dart`) wired to `/home`.
- Aggregates real persisted records from existing encrypted, profile-scoped foundation repositories (zero new DB tables, zero fake scores/achievements, zero network error messages).
- Enforced honest `noData`/`unavailable`/`restDay` progress rules, planned+consumed meal counting, hydration safety cap (`100%` + neutral note above `150%`), and rest-day exclusion from overall denominator.
- Added Smart Import `ON-DEVICE` entry card, original ASCEND calm motivation messages, Dark/Light selective-glass progress card, responsive 1-column / 2-column layout (`>= 760dp`), offline error + retry, and loading/empty views.
- Added `test/unit/dashboard_aggregation_test.dart` (incl. encrypted 2-profile isolation & switching test) and `test/widget/home_dashboard_screen_test.dart`.
- Added `docs/05-features/HOME_DASHBOARD_IMPLEMENTATION.md`.

### Added / Integrated (2026-12-25 — Step 14 App Architecture, State & Navigation Integration, uncommitted)
- Added deterministic `initializeApplication(container)` bootstrap sequence (`lib/app/bootstrap/app_bootstrap.dart`) connecting config, safe logging, secure storage, encrypted DB + health verification, profile session hydration, lock-state evaluation, and unlocked-only theme/locale restoration.
- Added explicit `AppGateState` model & pure `resolveAppGateState(...)`, `appConfigProvider`, `appLifecycleStateProvider`, `profileScopeContextProvider`, `activeProfilePreferencesProvider`, `appThemeModeProvider`, and `appLocaleProvider` (`lib/app/state/app_state.dart`).
- Rebuilt `app_router.dart` with `StatefulShellRoute.indexedStack` (5 tabs), all 12 clearly labeled structural placeholder destinations (`/home`, `/smart-import`, `/nutrition`, `/hydration`, `/workouts`, `/sleep-recovery`, `/reflection`, `/calendar`, `/achievements`, `/league` [`LOCAL`], `/reports`, `/settings`), `/startup`, `/startup-error`, `/onboarding`, `/profiles/:id/delete`, reactive `refreshListenable`, and pure loop-safe `resolveAppRedirect(...)` guards blocking locked-profile shell & mutation routes.
- Added responsive `MainAppShell` (`NavigationBar` `< 600dp`, `NavigationRail` `>= 600dp`) with active-profile avatar chip, Lock action, Settings button, and `PlaceholderDestinationScreen`.
- Wired `AscendApp` lifecycle (`paused`, `hidden`, `detached`) to `appLifecycleStateProvider` and `lockIfProtected()`, plus navigation from profile selection/unlock into `/home` and immediate theme/locale refresh on profile edits.
- Added unit, widget, and integration tests covering state transitions, route guards, profile-scoped invalidation, unlocked-only theme/locale restoration, responsive shell, lifecycle locking, and end-to-end encrypted bootstrap/PIN flows.
- Marked `ADR-002` (Riverpod) and `ADR-003` (GoRouter) as `Accepted (Implemented — Step 14)` and added `docs/02-architecture/STEP_14_APP_INTEGRATION.md`.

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
