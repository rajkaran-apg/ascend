---
title: Production Database Implementation (Step 12)
project: ASCEND
status: Implemented
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - database
  - security
  - step-12
---

# Production Database Foundation — Step 12

## Purpose

Documents the **actually implemented** encrypted local database foundation inside `app/mobile/` (`kAscendSchemaVersion = 1`), strictly separating implemented behavior from planned feature logic.

## Implemented Stack

| Layer | Package / Mechanism | Resolved Version | License |
| :--- | :--- | :--- | :--- |
| **ORM / SQLite** | `drift` + `drift_dev` / `build_runner` | `2.36.0` / `2.17.2` | MIT |
| **Encrypted Engine** | `sqlite3` w/ `hooks.user_defines.sqlite3.source: sqlite3mc` | `3.9.4` (`sqlite3mc 2.8.0`, `SQLite 3.54.1`) | MIT (+ bundled third-party notices) |
| **Secure Key Storage** | `flutter_secure_storage` (`resetOnError: false`, `first_unlock_this_device`) | `10.3.4` | BSD-3-Clause |
| **File & IDs** | `path_provider`, `path`, `uuid` | `2.1.7`, `1.9.1`, `4.7.0` | BSD-3 / MIT |

## Implemented Source Files

- `lib/core/errors/database_failure.dart` — Typed fail-closed error codes (`missingKey`, `invalidKey`, `keyStoreUnavailable`, `encryptionUnavailable`, `wrongKeyOrCorrupt`, `migrationFailed`, `profileNotFound`, `recordNotFound`, `constraintViolation`, `databaseUnavailable`).
- `lib/core/security/database_key_manager.dart` — `SecureKeyStore` abstraction, `FlutterSecureKeyStore` (`AndroidOptions(resetOnError: false)` + `IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device)`), and `DatabaseKeyManager` (256-bit CSPRNG hex DEK, post-write read-back verify, iOS reinstall orphan-key rotation, fail-closed on existing DB missing/malformed key).
- `lib/core/database/app_tables.dart` — **14 normalized Drift tables** with explicit indexes and SQLite `CHECK` constraints (zero unlicensed food/exercise seed data bundled).
- `lib/core/database/database_migrations.dart` — Transaction-wrapped forward-only `DatabaseMigrationRunner` with `PRAGMA foreign_key_check;` verification and rollback on failure.
- `lib/core/database/app_database.dart` + generated `app_database.g.dart` — Opens `ascend.db` with `PRAGMA key` FIRST, verifies `sqlite3mc_version()` (no plaintext fallback), enforces `PRAGMA foreign_keys = ON;`, enables `WAL`, exposes `checkHealth()` (incl. `CREATE VIRTUAL TABLE temp._ascend_fts_probe USING fts5(t);`).
- `lib/core/database/database_providers.dart` — Riverpod lifecycle (`appDatabaseProvider`, `activeProfileIdProvider`, repository providers, `DatabaseInitResult`).
- `lib/app/bootstrap/app_bootstrap.dart` & `lib/main.dart` — Async fail-closed startup initialization recording `DatabaseInitResult` (logs error code only — never keys or sensitive records).
- **5 profile-scoped repositories** under `lib/shared/repositories/`:
  - `profile_repository.dart`
  - `nutrition_foundation_repository.dart`
  - `hydration_foundation_repository.dart`
  - `workout_foundation_repository.dart`
  - `wellbeing_foundation_repository.dart`
- **Android Auto Backup exclusion:** `android/app/src/main/res/xml/data_extraction_rules.xml`, `full_backup_content.xml`, and `AndroidManifest.xml` (`allowBackup="false"`).

## Schema Implemented (`v1` — 14 Tables)

1. `profiles` — root owner (`id`, `display_name`, `avatar_key`, `security_enabled`, `biometric_enabled`, `league_opt_in`, `is_active`, `is_deleted`, `created_at`, `last_active_at`)
2. `profile_settings` — 1:1 preferences & targets (`profile_id` PK/FK cascade)
3. `foods` — nullable `profile_id` (seed vs. custom), nullable nutrients (unknown ≠ `0`), `verification_status` CHECK
4. `meal_records` — distinct `planned` vs. `consumed` status CHECK
5. `meal_entries` — `food_id` `ON DELETE SET NULL` + macro/name snapshots
6. `hydration_records` — `amount_ml > 0` CHECK
7. `exercises` — nullable `profile_id` (seed vs. custom)
8. `workout_records` — status CHECK (`planned`, `in_progress`, `completed`, `discarded`)
9. `workout_set_records` — `exercise_id` `ON DELETE SET NULL` + name snapshot
10. `sleep_records` — nullable bedtime/wake/duration, `sleep_quality`/`energy_level` `1..5` CHECK
11. `reflection_records` — private journal entries scoped to `profile_id`
12. `achievement_definitions` — `target_value > 0` CHECK
13. `profile_achievements` — composite PK `(profile_id, achievement_id)`
14. `discipline_calendar_entries` — rest-day & completion foundation

## Profile Isolation & Deletion Strategy

- **Single encrypted DB + mandatory `profile_id` FK ownership** (Option A from [[PROFILE_DATA_ISOLATION]]).
- Every profile-owned repository read, update, and delete includes `profile_id` filtering (no unscoped `getAll*` methods on user-owned records).
- Deleting a profile executes a **hard cascade delete inside a single SQLite transaction** (`ON DELETE CASCADE`). Higher layers must clean up OS notifications, widget snapshots, and temp files once those features land.

## Implemented vs. Planned

- **Implemented in Step 12:** Encrypted DB opener, key lifecycle manager, 14-table schema v1, migration runner, 5 profile-scoped repositories, Android Auto Backup exclusion, startup health hook, and 17 passing unit/widget tests.
- **NOT yet implemented (future milestones):** Feature UI screens, Smart Import, `.ascendbak` backup UI, local notifications, widgets, licensed seed food/exercise datasets, PIN/biometric UI lock flow, Android R8 release build verification, and iOS Xcode build/`PrivacyInfo.xcprivacy`.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[PROFILE_DATA_ISOLATION]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[DATABASE_MIGRATION_STRATEGY]]
- [[TECHNICAL_FEASIBILITY_REPORT]]
- [[ADR_INDEX]]
