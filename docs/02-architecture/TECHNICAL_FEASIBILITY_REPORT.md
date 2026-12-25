---
title: Technical Feasibility Report (Step 11)
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - architecture
  - step-11
  - feasibility
  - prototypes
---

# Technical Feasibility Report — Step 11 Prototypes

## Executive Summary

All six isolated Step 11 feasibility experiments were created under `tools/prototypes/` (strictly separate from production `app/mobile/`). **Zero prototype dependencies leaked into `app/mobile/pubspec.yaml`**, zero real personal data was used, and zero cloud APIs or external uploads were invoked.

| Experiment | Location | Status | Decision Impact |
| :--- | :--- | :--- | :--- |
| **Encrypted Database (`sqlite3mc` + Drift)** | `tools/prototypes/encrypted_database/` | **`PARTIAL`** *(desktop PASS; Android R8 & iOS Xcode pending)* | **`ADR-005` & `ADR-006`: VALIDATED WITH LIMITATIONS** |
| **Smart Plan Import (`document_extraction`)** | `tools/prototypes/document_extraction/` | **`PARTIAL`** *(Tier 1/2 Dart PASS; native PDF/OCR pending)* | **`ADR-010`: VALIDATED WITH LIMITATIONS** |
| **Offline Food Database (`food_database`)** | `tools/prototypes/food_database/` | **`PASS`** | **FTS5 + USDA CC0 strategy validated; IFCT 2017 license restricted!** |
| **Local Notifications (`notifications`)** | `tools/prototypes/notifications/` | **`PARTIAL`** *(policy sim PASS; device/iOS pending)* | **`ADR-011`: VALIDATED WITH LIMITATIONS** *(iOS 64-limit breach caught!)* |
| **Encrypted Backup & Restore (`backup_restore`)** | `tools/prototypes/backup_restore/` | **`PASS`** *(mid-range mobile KDF tuning pending)* | **`ADR-015`: VALIDATED WITH LIMITATIONS** |
| **Platform Validation (`platform_validation`)** | `tools/prototypes/platform_validation/` | **`PARTIAL`** *(audit PASS; iOS **`NOT TESTED`**)* | **`ADR-007` & `ADR-013`: REQUIRES FURTHER INVESTIGATION / iOS pending** |

> **Host Environment (`2026-12-25`):** Windows 11, Flutter `3.50.4` / Dart `3.14.4`, JDK 17 (`JAVA_HOME`), Android SDK `36` + NDK `28.2.13676358`, CMake `3.22.1`, AVD `Medium_Phone_API_37.0`. Disk free: `C:\ 17.42 GB`, `D:\ 154.94 GB`, `V:\ 93.51 GB`. **macOS / Xcode unavailable** — every iOS runtime/build/signing/WidgetKit check is **`NOT TESTED`**.

---

## 1. Encrypted Database (`drift 2.36.0` + `sqlite3 3.9.4` + `sqlite3mc 2.8.0`)

- **Breakthrough confirmed:** Dart build hooks (`hooks.user_defines.sqlite3.source: sqlite3mc`) compiled and ran cleanly on **Dart `3.14.4`**, eliminating legacy `sqlcipher_flutter_libs` / `sqlite3_flutter_libs` collisions.
- **Verified runtime facts:**
  - `SQLite version: 3.54.1` · `sqlite3mc_version(): SQLite3 Multiple Ciphers 2.8.0` · `PRAGMA cipher: chacha20` · **`FTS5: true`**.
  - Plaintext markers absent in `.db`, notes, and `.db-wal`; plaintext `"SQLite format 3"` magic absent on disk.
  - Wrong key & no-key opens both fail closed (`SqliteException(26): file is not a database`).
  - Encrypted forward migration (`v1 → v2`) preserved all rows; Drift `NativeDatabase` read encrypted DB cleanly.
  - 2-profile isolation passed (forged cross-profile lookup returned `0`; `ON DELETE CASCADE` deleted only `prof-a`).
- **Measured benchmarks (20,000 encrypted rows, Windows host):**
  - Bulk insert (`10k` meals + `10k` hydration): **`170 ms`** · DB size: **`1.95 MB`** (`2,039,808 B`).
  - Annual grouped aggregation (avg 20 runs): **`4.60 ms`** · Indexed single-day aggregation (avg 100 runs): **`0.052 ms`**.
- **Remaining before production `Accepted`:** Flutter Android `release` APK build with **R8/ProGuard** + NDK ABIs, `THIRD_PARTY_NOTICES.md` attribution for `sqlite3mc` bundled components, and iOS Xcode build (**`NOT TESTED`**).

## 2. Smart Plan Import (Zero Cloud)

- **Pure-Dart Tier 1 & Tier 2 (`PASS`):**
  - `TXT` (`195 B`): `6` items extracted, `3` flagged (`duplicateEntry`, `missingRequired+ambiguousValue`, `unknownUnit`), `143.8 ms`.
  - `CSV` (`113 B`): `3` items extracted, `1` flagged (`missingRequired` preserved as `null`), `54.7 ms`.
  - `XLSX` (`4,882 B`): `zipSafe=true`, `3` rows, `1` ambiguous `?` sets flagged, `60 ms`.
  - `DOCX` (`375 B`): `zipSafe=true`, `3` items, `1` flagged, `2 ms`.
  - Spoofed `.docx` rejected by ZIP magic bytes; fake PDF rejected vs. `%PDF` detected.
- **Parser bug caught honestly:** Naive unit regex accepted `"some scoop"` without requiring a leading numeric quantity — production parser must enforce `<number> + <unit>`.
- **Evaluated native options (not yet built in CLI spike):**
  - **`PDF` (text):** `pdfrx` / `pdfrx_engine` (MIT + PDFium BSD-style) adds **~10–25 MB raw** across ABIs (sliced smaller via AAB/App Store).
  - **`JPG`/`PNG` OCR:** `google_mlkit_text_recognition` **bundled** model works offline (`~4 MB/script/arch` Android; `~38 MB/script` iOS for Devanagari/Latin), **but** carries Google ML Kit SDK terms + internal Play Services diagnostic telemetry hooks requiring legal/privacy review before shipping. Avoid unbundled Play Services download (breaks pure offline first-run).

## 3. Offline Food Database & Licensing

- **Schema & search benchmark (`10,000` synthetic rows, Windows host):**
  - Seed time (`foods + aliases + servings + FTS5`): **`594 ms`** · Size: **`5.27 MB`** (`5,529,600 B`).
  - **`FTS5 unicode61` prefix search (avg 600 queries): `0.357 ms/query`** vs. `LIKE %term%` alias JOIN: **`24.780 ms/query`** (**`69×` faster**).
  - Unknown nutrients preserved as `NULL` (Paneer fiber = `null`, never fabricated `0`); serving math verified (`2 katori` = `300 g`); custom food isolation verified (`0` cross-profile leaks).
- **CRITICAL licensing finding:**
  - **IFCT 2017 (ICMR–NIN, India):** Proprietary / All Rights Reserved (no open redistribution license). **Do NOT scrape or bundle without explicit written ICMR–NIN permission.**
  - **USDA FoodData Central:** **CC0 1.0 Universal (Public Domain)** — safe unrestricted commercial/offline base.
  - **Open Food Facts:** **ODbL (Share-Alike)** — requires attribution and keeps derived DB open; evaluate carefully against closed encrypted app DB boundaries.
  - **Recommended v1.0 strategy:** USDA CC0 base + first-party curated Indian composite staples (explicitly tagged `ESTIMATED`) + user-created custom foods.

## 4. Local Notifications (`flutter_local_notifications`)

- **Simulation results:** Quiet hours (`22:00–07:00`), hydration target cutoff (`6` alerts suppressed when goal met), profile ID-range cleanup, and timezone wall-clock shift detection all passed.
- **CRITICAL iOS FINDING:** **`5` profiles × `16` repeating alerts = `80` triggers → EXCEEDS iOS's hard `64` pending notification cap!** Architecture must schedule only the active profile or cap/compact triggers on iOS.
- **Android exact alarm policy:** Default to **inexact** (`inexactAllowWhileIdle`) for hydration/meals/workouts/reflection; avoid `USE_EXACT_ALARM` (Play Store restricted). Add `RECEIVE_BOOT_COMPLETED` + boot receiver for reboot persistence.
- **Status:** Real Android Doze/OEM reboot delivery and iOS `UNUserNotificationCenter` are **`NOT TESTED`**.

## 5. Encrypted Backup & Restore (`.ascendbak`)

- **Implemented with `cryptography 2.9.0` (Apache-2.0):** `ASCBAK` header (authenticated as AAD) + `Argon2id` + `AES-256-GCM`.
- **All 8 security/safety checks passed:** Single- & multi-profile round trips, wrong passphrase rejected (`AUTH_FAILED`), header tamper rejected (`UNSUPPORTED_VERSION` — flipped byte hit version field; AAD also protects remaining header), ciphertext tamper rejected (`AUTH_FAILED`), future `v99` rejected before KDF (`0 ms`), mid-commit failure left live store intact, duplicate profile blocked without remap & remapped cleanly when requested.
- **Measured benchmarks (Pure Dart VM, Windows desktop):**
  - `Argon2id`: Light (`16 MiB, 2 it`) **`231 ms`** · OWASP-min (`19 MiB, 2 it`) **`311 ms`** · OWASP-strong (`46 MiB, 1 it`) **`381 ms`**.
  - `AES-256-GCM` payload: `500` meals (`73.6 KB`) enc **`49 ms`** / dec **`132 ms`** · `3,000` meals (`446.2 KB`) enc **`103 ms`** / dec **`176 ms`** · `10,000` meals (`1,492.1 KB`) enc **`305 ms`** / dec **`331 ms`**.
- **Caveat:** Budget Android ARM devices will run pure-Dart `Argon2id` slower — benchmark in a Flutter `Isolate` on mid-range hardware before locking final cost params.

## 6. Platform Validation & Critical Security Catch

- Read-only audit of `app/mobile/`: `minSdk = 26`, `compileSdk`/`targetSdk = 36`, iOS `15.0`, `com.ascend.fitness`, zero explicit Android permissions, zero prototype dependency leaks.
- **CRITICAL `flutter_secure_storage` v10/v11 CATCH:**
  1. `encryptedSharedPreferences` is **deprecated/removed** in v10/v11 (replaced by native RSA-OAEP + AES-GCM ciphers).
  2. **`resetOnError` now defaults to `true`!** For the ASCEND DB encryption key (DEK), **explicitly set `resetOnError: false`** so a transient Keystore glitch never silently wipes the DEK and destroys access to user data!
- **Missing pre-release native artifacts (expected at this stage):** `android/app/src/main/res/xml/data_extraction_rules.xml` (exclude encrypted DB from Android Auto Backup) and `ios/Runner/PrivacyInfo.xcprivacy`.
- **iOS (`WidgetKit`, Keychain runtime, signing, simulator):** **`NOT TESTED`** (Windows host).

## Key Risks & Next Actions Before Feature Code

1. **Android R8 build spike** for `drift` + `sqlite3mc` hooks + `flutter_secure_storage` (`resetOnError: false`).
2. **Mid-range Android benchmark** for `Argon2id` inside a background Isolate.
3. **Notification design update:** enforce ≤ `64` pending trigger budget across multi-profile iOS devices.
4. **Legal review:** IFCT 2017 permission or USDA CC0 commitment; Google ML Kit SDK telemetry/terms review; DPDP & child safety; trademark clearance.
5. **macOS / Xcode CI or hardware access** required before any iOS runtime validation or `WidgetKit` implementation.

## Related Documents

- [[TECHNOLOGY_STACK]]
- [[ENCRYPTION_ARCHITECTURE]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[SMART_IMPORT_ARCHITECTURE]]
- [[ADR_INDEX]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[KNOWN_ISSUES]]
