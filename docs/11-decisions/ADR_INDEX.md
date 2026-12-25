---
title: ADR Index
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - decisions
  - adr
  - step-4
---

# ADR Index

## Purpose

Central registry of **ASCEND Architecture Decision Records (ADRs)** created in Step 4. Only decisions backed by explicit product direction and verified compatibility are marked **Accepted**; package-level, spike-dependent, or owner-policy choices remain **Proposed**.

## Status Key

- **Accepted:** Ratified architectural baseline.
- **Proposed:** Evaluated and recommended, pending owner approval and/or Step 5 build spike.
- **Rejected:** Evaluated and declined.
- **Superseded:** Replaced by a newer ADR.

## Summary Counts

- **Accepted:** `7` (`ADR-001`, `ADR-004`, `ADR-005`, `ADR-006`, `ADR-008`, `ADR-009` — implemented in Step 12, pending Android release R8 & iOS build verification noted per row; `ADR-007` implemented w/ `resetOnError: false`!)
- **Proposed:** `8` (`ADR-002`, `ADR-003`, `ADR-010`–`ADR-015`)
- **Rejected / Superseded:** `0`

## Formal ADR Register

| ID | ADR Document | Status | What Is Needed to Accept / Next Action |
| :--- | :--- | :--- | :--- |
| `ADR-001` | [[ADR-001-flutter-framework]] | **Accepted** | Pin exact stable Flutter/Dart SDK at Step 5 |
| `ADR-002` | [[ADR-002-riverpod-state-management]] | Proposed | Owner approval of `flutter_riverpod` (`3.x` vs `2.x`) & manual vs. codegen style |
| `ADR-003` | [[ADR-003-gorouter-navigation]] | Proposed | Owner approval + pin `go_router` compatibility w/ Flutter stable |
| `ADR-004` | [[ADR-004-clean-architecture-feature-first]] | **Accepted** | Enforce boundaries during PR reviews from Step 5 |
| `ADR-005` | [[ADR-005-drift-and-sqlite]] | **Accepted (Implemented — Step 12)** | `drift 2.36.0` + `drift_dev 2.36.0` + 14-table schema `v1` + 17 passing tests in `app/mobile/` |
| `ADR-006` | [[ADR-006-database-encryption]] | **Accepted (Implemented — Step 12)** | `sqlite3mc 2.8.0` via build hook active in `app/mobile/`; verify Android R8 release + iOS Xcode build + `THIRD_PARTY_NOTICES.md` |
| `ADR-007` | [[ADR-007-secure-key-management]] | **Accepted (Implemented — Step 12)** | `flutter_secure_storage 10.3.4` (`resetOnError: false`, `first_unlock_this_device`); iOS Keychain runtime pending macOS/Xcode |
| `ADR-008` | [[ADR-008-offline-first-persistence]] | **Accepted** | Revisit `INTERNET` permission stripping in release builds (`OTD-006`) |
| `ADR-009` | [[ADR-009-profile-isolation]] | **Accepted (Implemented — Step 12)** | Option A (`profile_id` + `ON DELETE CASCADE` + scoped repos) verified across 2-profile tests |
| `ADR-010` | [[ADR-010-smart-import-processing]] | Proposed (**VALIDATED WITH LIMITATIONS**) | Tier 1/2 (`TXT/CSV/XLSX/DOCX`) pure-Dart PASS; fix bare-unit regex; `pdfrx` (~10–25 MB) & bundled ML Kit (~4 MB Android / ~38 MB iOS + telemetry review) pending |
| `ADR-011` | [[ADR-011-local-notifications]] | Proposed (**VALIDATED WITH LIMITATIONS**) | Step 11 caught **5×16 = 80 > iOS 64 pending limit**; default inexact alarms on Android; device/reboot & iOS tests pending |
| `ADR-012` | [[ADR-012-pdf-csv-reporting]] | Proposed | Owner approval + confirm Unicode font bundling scope (`OTD-010`) |
| `ADR-013` | [[ADR-013-android-ios-widgets]] | Proposed (**REQUIRES FURTHER INVESTIGATION**) | Android native `AppWidget`/Glance feasible; iOS `WidgetKit` **`NOT TESTED`** (requires macOS/Xcode) |
| `ADR-014` | [[ADR-014-local-league-scoring]] | Proposed | Approve `25/25/25/25` capped weights, shared-rank tie-break & minor opt-in default |
| `ADR-015` | [[ADR-015-backup-and-restore]] | Proposed (**VALIDATED WITH LIMITATIONS**) | Step 11 `.ascendbak` (`cryptography 2.9.0`, `Argon2id` `311 ms` desktop + `AES-256-GCM` AAD) PASS; tune `Argon2id` on mid-range Android Isolate |

## Creating a New ADR

Copy [[ADR_TEMPLATE]] into `docs/11-decisions/` named `ADR-XXX-short-kebab-title.md` and register it above with status `Proposed`.

## Related Documents

- [[ADR_TEMPLATE]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[TECHNICAL_FEASIBILITY_REPORT]]
- [[ARCHITECTURE_REVIEW]]
- [[DECISION_LOG]]
