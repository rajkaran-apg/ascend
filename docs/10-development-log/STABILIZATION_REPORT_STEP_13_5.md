---
title: Stabilization & Repository Recovery Report (Step 13.5)
project: ASCEND
status: Verified Locally (Pending Owner Review & Commits)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - stabilization
  - step-13-5
  - git
  - security
---

# ASCEND — Step 13.5 Stabilization & Repository Recovery Report

## 1. Initial Repository & Git Audit

- **Branch:** `Raj` (in sync with `origin/Raj`, `main`, `origin/main` at single commit `94eeab7` — `chore: initialize ASCEND project directory structure`, 99 empty `.gitkeep` files).
- **Pre-Step-13.5 Working Tree:** `0` staged, `0` modified tracked files, **`522` untracked files** (`349` collapsed entries via `git status --porcelain`).
- **Secret & Artifact Scan:** Zero filename or content hits for API keys, private keys, keystores, `.env`, `.db`, `.sqlite`, or `.ascendbak`. `.impeccable/hook.cache.json` is excluded via `.git/info/exclude`; `local.properties`, `.dart_tool/`, `.flutter-plugins-dependencies`, and `android/app/debug` are properly ignored.

### Categorized Inventory (Pre-Step-13.5: 522 Untracked Files)

| Category | File Count |
| :--- | :---: |
| 1. Project documentation (`docs/`, `obsidian/`) | `110` |
| 2. Architecture & database (`docs/02-`, `03-`, `11-`, `core/database`, `core/errors`, `shared/repositories`) | `56` |
| 3. Security & profiles (`core/security`, `core/logging`, `features/profiles`) | `14` |
| 4. Branding & design assets (`assets/`, `design/`) | `174` |
| 5. Flutter app foundation (`app/mobile/` app shell, platform scaffolding, `pubspec.*`) | `75` |
| 6. Tests (`app/mobile/test/`) | `9` |
| 7. Legal & privacy documentation (`legal/`, `SECURITY.md`, `docs/06-`, `docs/07-`) | `18` |
| 8. Tooling, AI & repo config (`.agents/`, `.antigravity/`, `.github/`, `tools/`, root governance) | `66` |
| **Total** | **`522`** |

### Recommended Safe Logical Commit Sequence *(Nothing Staged or Committed)*

1. `chore: add repository governance, ignore rules, and AI workflow configs`  
   (`.gitignore`, `.gitattributes`, `AGENTS.md`, `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`, `SECURITY.md`, `.agents/`, `.antigravity/`, `.github/`)
2. `docs: add foundational documentation, Obsidian dashboard, and architecture ADRs`  
   (`docs/`, `obsidian/`, `THIRD_PARTY_NOTICES.md`)
3. `design: add brand identity, design system, wireframes, mockups, and brand assets`  
   (`assets/`, `design/`)
4. `chore(prototypes): add isolated Step 11 technical feasibility spikes`  
   (`tools/prototypes/`)
5. `feat(app): initialize Flutter mobile foundation, CI workflow, and launcher icons`  
   (`app/mobile/` excluding DB & profiles, `.github/workflows/flutter_ci.yml`, `app/mobile/ios/Runner/PrivacyInfo.xcprivacy`, `app/mobile/android/key.properties.example`)
6. `feat(database): add encrypted Drift sqlite3mc database foundation and scoped repositories`  
   (`app/mobile/lib/core/database/`, `app/mobile/lib/core/errors/`, `app/mobile/lib/core/security/`, `app/mobile/lib/core/logging/`, `app/mobile/lib/shared/repositories/`, DB tests)
7. `feat(profiles): add offline multi-profile management with Argon2id PIN isolate and biometrics`  
   (`app/mobile/lib/features/profiles/`, profile tests)
8. `fix(startup): surface explicit fail-closed database startup error and safe retry UI`  
   (`app/mobile/lib/app/bootstrap/app_bootstrap.dart`, `app/mobile/lib/features/home/presentation/foundation_screen.dart`, startup/router tests)

## 2. Fixes Implemented in Step 13.5

### Database Startup Failure Handling
- Added `DatabaseInitLoading` to sealed `DatabaseInitResult` (`database_providers.dart`).
- Added `DatabaseFailure.isRetryable` and privacy-safe `DatabaseFailure.userFacingMessage` (`database_failure.dart`). No keys, PINs, file paths, or exception types are shown in UI copy.
- Added `DatabaseStartupStateNotifier.retry()` (`app_bootstrap.dart`), which invalidates `appDatabaseProvider` and re-runs health verification **without** deleting or recreating any existing DB or encryption key.
- Rebuilt `FoundationScreen` as a `ConsumerWidget` handling `null`/`DatabaseInitLoading`, `DatabaseInitError` (with non-destructive reassurance and retry button **only** when `isRetryable == true`), and `DatabaseInitSuccess` (the only state showing *"Manage local profiles"*).
- Updated `app_startup_test.dart` and `app_router_test.dart` to test loading, ready, retryable failure + recovery, non-retryable failure (no retry button), and repeated-failure notifier retry.
- **Riverpod 3.5.0 Auto-Retry Bug Caught & Fixed:** Running `flutter test` caught that `appDatabaseProvider` inherited Riverpod 3's default exponential auto-retry on errors (causing a 30s timeout and risking silent background retries on missing/mismatched keys). Added `retry: (int retryCount, Object error) => null` on `appDatabaseProvider` plus `ref.mounted` guards in `DatabaseStartupStateNotifier`.

### Argon2id Performance & Security
- Offloaded `Argon2id` derivation (`19 MiB`, `2` iterations, `1` lane, `32 B`) in `ProfilePinService` to a pure top-level `_runArgon2idInIsolate(...)` helper using `Isolate.run(...)` so hashing/verification never blocks the main UI isolate.
- Preserved algorithm, OWASP RFC 9106 baseline parameters, random 16-byte salt, constant-time byte comparison, and persistent progressive cooldowns (`15s → 30s → 60s → 300s`).
- Never logs or persists plaintext PINs; wraps isolate failures safely into `ProfileFailureCode.storageError`.
- Added production-parameter round-trip test in `profile_pin_service_test.dart`.

### Release, iOS Privacy & Licensing
- **Android Release Signing (`app/mobile/android/app/build.gradle.kts`):** Removed silent fallback to `signingConfigs.getByName("debug")`. Release signing now reads `ASCEND_KEYSTORE_PATH`, `ASCEND_STORE_PASSWORD`, `ASCEND_KEY_ALIAS`, `ASCEND_KEY_PASSWORD` (or untracked `android/key.properties`). Explicit `verifyReleaseSigning` task blocks release assembly/bundling if unconfigured, while debug builds remain unaffected. Added `app/mobile/android/key.properties.example`.
  - **Release Build Procedure (local/CI):**
    1. Provide an offline-backed upload keystore outside Git.
    2. Either copy `android/key.properties.example` to `android/key.properties` (gitignored) or export the 4 `ASCEND_*` environment variables.
    3. Run `flutter build appbundle --release` (and verify `sqlite3mc` hooks + R8 shrinking on a real Android device).
- **iOS Privacy Manifest (`app/mobile/ios/Runner/PrivacyInfo.xcprivacy`):** Created honest draft (`NSPrivacyTracking: false`, empty domains/collected data/app-owned API types). **Not** added to `Runner.xcodeproj/project.pbxproj` (avoiding blind edits on Windows). **iOS builds/linting remain `NOT TESTED`.**
- **Third-Party Notices (`THIRD_PARTY_NOTICES.md`):** Documented exact resolved versions from `app/mobile/pubspec.lock`, `sqlite3mc` component caveat, excluded datasets/SDKs (IFCT 2017, ML Kit), and pre-release upstream `LICENSE` verification checklist.

### Brand Asset Integration
- Copied 20 PNGs from `design/branding/app-icon/exports/android/mipmap-*/` into `app/mobile/android/app/src/main/res/mipmap-*/`.
- Added `app/mobile/android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` wiring `@mipmap/ic_launcher_background`, `@mipmap/ic_launcher_foreground`, and `@mipmap/ic_launcher_monochrome`.
- Copied 15 PNGs from `design/branding/app-icon/exports/ios/AppIcon.appiconset/` into `app/mobile/ios/Runner/Assets.xcassets/AppIcon.appiconset/` (`Contents.json` verified identical).
- All master assets inside `design/branding/` remain untouched.

### CI Quality Foundation
- Created `.github/workflows/flutter_ci.yml` running `flutter pub get`, `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze --no-pub`, and `flutter test --no-pub` on `ubuntu-latest` with Flutter `3.50.4`. Zero secrets or release/deploy steps. Not yet run on GitHub.

### Documentation Reconciliation
Reconciled: `.antigravity/context/CURRENT_PROJECT_STATE.md`, `docs/10-development-log/MILESTONE_TRACKER.md` (fixed duplicate `M14` rows), `docs/10-development-log/CHANGELOG.md`, `docs/10-development-log/KNOWN_ISSUES.md`, `docs/11-decisions/OPEN_TECHNICAL_DECISIONS.md`, `obsidian/PROJECT_STATUS.md`, and outer vault card `Project/_notes/ASCEND App.md`.

## 3. Verified Validation Results (2026-12-25)

- `dart format lib test`: **PASS** (43 files formatted cleanly; `test/widget/app_startup_test.dart` formatted after final edit)
- `flutter analyze --no-pub`: **PASS** — `No issues found! (ran in 2.5s)`
- `flutter test --no-pub`: **PASS** — `34/34 All tests passed! (7s)` (including new startup loading/error/retry tests and production-param `Argon2id` isolate test)
- `flutter build apk --debug --no-pub`: **PASS** — `Built build\app\outputs\flutter-apk\app-debug.apk (75.4s)`
- `iOS build / plutil / Xcode Privacy Report`: **NOT TESTED** (Windows host)

## 4. Remaining Unresolved Items & Risks

- **Git:** All Steps 2–13.5 changes remain uncommitted pending owner approval.
- **iOS (`NOT TESTED`):** Requires macOS/Xcode to link `PrivacyInfo.xcprivacy` into `Runner` target, run `plutil -lint`, generate Privacy Report, build, and test Keychain/Face ID/AppIcon.
- **Android R8 & Hardware:** Release build with `sqlite3mc` hooks, real-device `BiometricPrompt`, `resetOnError: false`, and mid-range Android `Argon2id` isolate timing remain to be tested.
- **Legal / IP:** `legal/` is empty (DPDP, child safety 12–17, disclaimers, trademark, IFCT 2017/USDA CC0 decision, ML Kit telemetry terms, upstream `LICENSE` text verification).
- **Deferred Code Hardening:** `GoRouter` redirect guard for locked profiles (`KI-011`), wiring `DatabaseMigrationRunner` into `AppDatabase.migration.onUpgrade` before schema `v2` (`KI-011`), wall-clock cooldown trade-off (`KI-012`), and Smart Import bare-unit regex fix (`KI-013`).

## 5. Related Documents

- [[MILESTONE_TRACKER]]
- [[KNOWN_ISSUES]]
- [[PROJECT_STATUS]]
- [[ANDROID_RELEASE_PLAN]]
- [[IOS_RELEASE_PLAN]]
- [[THIRD_PARTY_NOTICES]]
