---
title: Current Project State
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# Current Project State

> Update this file only when milestones are actually completed and verified.

## Snapshot (2026-12-25)

| Aspect | Current Factual State |
| :--- | :--- |
| **Current Milestone** | **Step 13.5 — Stabilization & Repository Recovery** *(verified locally: `dart format`, `flutter analyze`, `34/34` tests, Android debug APK; **NOT committed**)* |
| **Previous Milestones** | Step 1 (`94eeab7`) · Steps 2–13 completed on disk (uncommitted pending owner commit approval) |
| **Flutter Initialized?** | **Yes** (`app/mobile/`, `com.ascend.fitness`, `0.1.0+1`, Flutter `3.50.4` / Dart `3.14.4`, `minSdk 26`, iOS `15.0`) |
| **Application Code?** | **Yes** — Foundation + **encrypted Drift/`sqlite3mc` DB (`v1`, 14 tables)** + **explicit startup failure/retry screen** + **`features/profiles/`** (CRUD, safe switching, background-isolate `Argon2id` PIN lock, `local_auth 3.0.4` biometrics) |
| **Dependencies Installed?** | **Yes** (`flutter_riverpod 3.5.0`, `go_router 18.2.1`, `drift 2.36.0`, `sqlite3 3.9.4` w/ `sqlite3mc` hook, `flutter_secure_storage 10.3.4`, `cryptography 2.9.0`, `local_auth 3.0.4`, `path_provider 2.1.7`, `path 1.9.1`, `uuid 4.7.0`, `material_ui 1.14.0`, `cupertino_icons 1.0.9`) |
| **Approved Technical ADRs** | `7` Accepted (`ADR-001`, `ADR-004`–`ADR-009`), `8` Proposed (`ADR-002`, `ADR-003`, `ADR-010`–`ADR-015`) |
| **Launcher Icons** | Android (20 PNGs + adaptive XML) & iOS (15 PNGs) copied into `app/mobile/` from `design/branding/app-icon/exports/`. *iOS build NOT TESTED (Windows).* |
| **CI / Release Safety** | `.github/workflows/flutter_ci.yml` created (unrun remotely). Android release signing fails explicitly without env vars / `android/key.properties` (never falls back to debug signing). Draft `ios/Runner/PrivacyInfo.xcprivacy` and `THIRD_PARTY_NOTICES.md` created. |
| **Legal / Compliance Review** | **Not started** (`legal/` empty; required before public launch) |
| **Git Branch** | `Raj` (in sync with `origin/Raj`, `main`, `origin/main` at `94eeab7`; **all Steps 2–13.5 changes uncommitted**) |
| **Next Step** | **Step 14 — Pending** (do **not** start until owner reviews Step 13.5, runs local Flutter checks if needed, and approves Git commits) |

## Key Pending Items

- Review and commit Steps 2–13.5 using the logical commit sequence in `docs/10-development-log/STABILIZATION_REPORT_STEP_13_5.md`.
- Run/verify `dart format`, `flutter analyze`, `flutter test`, and Android debug/R8 release builds locally.
- Close remaining open technical decisions (`OTD-003`–`OTD-005`, `OTD-008`–`OTD-018`) in `docs/11-decisions/OPEN_TECHNICAL_DECISIONS.md`.
- Add `ios/Runner/PrivacyInfo.xcprivacy` to the Xcode `Runner` target and verify iOS builds on macOS/Xcode (`KI-001`).
- Complete upstream license verification for `THIRD_PARTY_NOTICES.md` and initiate legal/DPDP/IFCT/trademark review (`KI-004`, `KI-005`).

## References

- `obsidian/PROJECT_STATUS.md`
- `docs/10-development-log/MILESTONE_TRACKER.md`
- `docs/10-development-log/STABILIZATION_REPORT_STEP_13_5.md`
- `docs/10-development-log/KNOWN_ISSUES.md`
- `docs/11-decisions/OPEN_TECHNICAL_DECISIONS.md`
