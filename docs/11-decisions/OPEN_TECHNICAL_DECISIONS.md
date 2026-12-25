---
title: Open Technical Decisions
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - decisions
---

# Open Technical Decisions

## Purpose

Central register of technical, compatibility, data, security, and platform decisions — updated to match the actual Step 12/13/13.5 codebase without inventing unapproved choices.

## Decisions Register

| ID | Topic | Status | Actual State / Remaining Question | Related Doc |
| :--- | :--- | :--- | :--- | :--- |
| `OTD-001` | **SQLite Encryption Binding** | **Decided (Android R8 & iOS pending)** | Implemented `sqlite3 3.9.4` + `sqlite3mc 2.8.0` via Dart build hook (`ADR-006`). Still needs Android R8 release build + iOS Xcode verification. | [[DATA_ENCRYPTION]], [[PRODUCTION_DATABASE_IMPLEMENTATION]] |
| `OTD-002` | **Profile DB Isolation Model** | **Decided / Implemented** | Single encrypted DB with strict `profile_id` scoping + `ON DELETE CASCADE` (`ADR-009`). | [[PROFILE_DATA_ISOLATION]], [[PRODUCTION_DATABASE_IMPLEMENTATION]] |
| `OTD-003` | **Backup KDF & AEAD** | **Prototype Passed (Tuning Pending)** | `cryptography 2.9.0` (`Argon2id` + `AES-256-GCM`) validated on desktop in Step 11 (`ADR-015`). Still benchmark on mid-range Android Isolate. | [[BACKUP_AND_RESTORE]], [[TECHNICAL_FEASIBILITY_REPORT]] |
| `OTD-004` | **Smart Import Format Phasing** | **Open** | Decide whether v1.0 ships pure-Dart `TXT/CSV/XLSX/DOCX` only and defers `PDF`/`JPG`/`PNG` OCR. | [[SMART_IMPORT]] |
| `OTD-005` | **On-Device OCR Engine** | **Open** | Google ML Kit bundled model raises SDK terms / telemetry questions vs. pure offline promise. Legal review required. | [[SMART_IMPORT]], [[THIRD_PARTY_NOTICES]] |
| `OTD-006` | **OS Backup Exclusion & `INTERNET` Permission** | **Implemented (Android) / iOS Pending** | Android `allowBackup="false"`, `data_extraction_rules.xml`, `full_backup_content.xml` implemented; no `INTERNET` permission in `AndroidManifest.xml`. Verify merged release manifest & iOS `isExcludedFromBackup`. | [[LOCAL_STORAGE_SECURITY]], [[PERMISSIONS]] |
| `OTD-007` | **Minimum OS Versions** | **Provisionally Set** | Configured `minSdk = 26` (Android 8.0) and `iOS 15.0` in `app/mobile/`. Confirm before v1.0 store submission. | [[ANDROID_RELEASE_PLAN]], [[IOS_RELEASE_PLAN]] |
| `OTD-008` | **Widget Bridge Architecture** | **Open** | Evaluate Android Glance/`AppWidget` + iOS `WidgetKit` bridge (`ADR-013`; iOS requires macOS/Xcode). | [[HOME_SCREEN_WIDGETS]] |
| `OTD-009` | **Local Notification Strategy** | **Open (Constraint Found)** | Step 11 proved multi-profile alerts can exceed iOS `64`-pending cap (`KI-007`). Finalize active-profile scheduling & Android inexact alarm policy. | [[NOTIFICATIONS]] |
| `OTD-010` | **PDF Export Fonts & Engine** | **Open** | Select Dart PDF library & bundled Unicode fonts (Latin + Devanagari if localized). | [[ANALYTICS_AND_REPORTS]] |
| `OTD-011` | **Offline Seed Food & Exercise Data** | **Open (Risk Caught)** | IFCT 2017 is All Rights Reserved. Commit to USDA CC0 + curated `ESTIMATED` Indian composite staples or obtain written permission. | [[NUTRITION]], [[INTELLECTUAL_PROPERTY_GUIDELINES]] |
| `OTD-012` | **Local League Scoring & Tie-Breaker** | **Open** | Approve `25/25/25/25` capped weights, shared-rank tie-break, and minor opt-in default (`ADR-014`). | [[LOCAL_LEAGUE_AND_RANKINGS]] |
| `OTD-013` | **Optional PIN / Biometric Recovery UX** | **Implemented (Confirm Policy)** | Step 13 implements no hidden recovery PIN/bypass, `Argon2id` hash in `SecureKeyStore`, progressive cooldowns, and honest local-gate disclaimer. Confirm final user-facing copy. | [[MULTI_PROFILE_IMPLEMENTATION]] |
| `OTD-014` | **Materialized Cache vs. Live Queries** | **Open** | Prototype 20k-row aggregation ran in `4.60 ms` (desktop). Decide live queries vs. cached summaries in M15/M17. | [[DATA_MODEL_REQUIREMENTS]] |
| `OTD-015` | **Character Asset Format** | **Partially Open** | 4 geometric companion emblems delivered as SVGs; full anime portraits & animation format pending. | [[MOTIVATIONAL_CHARACTERS]] |
| `OTD-016` | **Historical Food Snapshot Behavior** | **Decided / Schema Implemented** | `meal_entries` and `workout_set_records` preserve name/macro snapshots with `ON DELETE SET NULL`. | [[PRODUCTION_DATABASE_IMPLEMENTATION]] |
| `OTD-017` | **iOS Build Environment** | **Open (Blocker for iOS)** | Windows host cannot build/sign/test iOS; plan macOS runner or Mac hardware path. | [[IOS_RELEASE_PLAN]] |
| `OTD-018` | **Localization Scope** | **Open** | English-only v1.0 vs. Hindi/Hinglish launch scope. | [[PROJECT_VISION]] |

## Related Documents

- [[ADR_INDEX]]
- [[STABILIZATION_REPORT_STEP_13_5]]
- [[KNOWN_ISSUES]]
