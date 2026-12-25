# ASCEND — Step 11 Technical Feasibility Prototypes

This workspace (`tools/prototypes/`) is **strictly isolated** from the production Flutter application in `app/mobile/`. Zero prototype dependencies are installed inside `app/mobile/pubspec.yaml`, and all test datasets are **100% synthetic** (no real personal data, no cloud calls, no copyrighted food datasets).

## Prototype Summary Matrix (`2026-12-25`)

| Prototype | Path | Core Validation | Conclusion | Key Evidence |
| :--- | :--- | :--- | :--- | :--- |
| **Encrypted Database** | `encrypted_database/` | `drift 2.36.0` + `sqlite3 3.9.4` + **`sqlite3mc 2.8.0`** Dart build hooks (`chacha20`, `FTS5`, migration, isolation, 20k-row perf) | **`PARTIAL`** *(desktop PASS; Android R8 & iOS Xcode pending)* | `170 ms` 20k insert, `1.95 MB`, `0.052 ms` day query, wrong key fails closed, zero plaintext markers |
| **Document Extraction** | `document_extraction/` | Local-only `TXT`, `CSV`, `XLSX`, `DOCX`, magic bytes, zip-bomb guard, review flags, PDF/OCR feasibility audit | **`PARTIAL`** *(Tier 1/2 Dart PASS; native PDF/OCR pending)* | Pure-Dart `TXT/CSV/XLSX/DOCX` parsed cleanly; spoofed `.docx` rejected; caught `"some scoop"` regex edge case |
| **Food Database** | `food_database/` | 10,000-row offline schema, aliases, servings, provenance (`VERIFIED`/`ESTIMATED`/`USER_ENTERED`), `NULL` preservation, licensing review | **`PASS`** | **`0.357 ms`** `FTS5` vs `24.78 ms` `LIKE` (**69× faster**), `5.27 MB`, IFCT 2017 license restriction flagged |
| **Notifications** | `notifications/` | Quiet hours, hydration goal cutoff, TZ shift math, profile deletion cleanup, iOS 64-pending cap simulation | **`PARTIAL`** *(logic PASS; Android/iOS device pending)* | **5 profiles × 16 alerts = 80 > iOS 64 cap** caught! Inexact alarm default documented |
| **Backup & Restore** | `backup_restore/` | `.ascendbak` container (`Argon2id` + `AES-256-GCM` + header AAD), tamper/version/rollback/duplicate tests | **`PASS`** *(mid-range mobile KDF tuning pending)* | `OWASP-min` `311 ms` desktop VM; `1.49 MB` enc `305 ms` / dec `331 ms`; all tamper/rollback tests rejected cleanly |
| **Platform Validation** | `platform_validation/` | Read-only audit of `app/mobile/`, `flutter_secure_storage` v11, backup exclusion, widgets, permissions, iOS status | **`PARTIAL`** *(audit PASS; iOS **`NOT TESTED`**)* | Caught `resetOnError: true` default in `flutter_secure_storage` v10+, missing `PrivacyInfo.xcprivacy`, zero leaked deps |

## Environment Note

- **Host:** Windows 11, Flutter `3.50.4`, Dart `3.14.4`, JDK 17 (`JAVA_HOME`), Android SDK `36` + NDK `28.2.13676358`, AVD `Medium_Phone_API_37.0`.
- **macOS / Xcode:** Unavailable — every iOS build, signing, Keychain runtime, `UNUserNotificationCenter`, and `WidgetKit` test is honestly marked **`NOT TESTED`**.
- Full feasibility report: `docs/02-architecture/TECHNICAL_FEASIBILITY_REPORT.md`.
