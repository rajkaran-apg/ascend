---
title: Encryption Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
  - step-4
---

# Encryption Architecture

## Purpose

Evaluates encrypted SQLite solutions and defines ASCEND's proposed encryption-at-rest architecture (`ADR-006`). **No encryption code is implemented in Step 4.**

## Encrypted SQLite Evaluation

| Option | Compatibility w/ Drift & Flutter | Licensing | Build / Maintenance Notes | Assessment |
| :--- | :--- | :--- | :--- | :--- |
| **`SQLite3MultipleCiphers` (`sqlite3mc`) via Drift `>= 2.32` + `sqlite3 >= 3.x` Dart build hooks** | **First-class recommended path** in official Drift encryption docs; standard SQLite C API | **MIT** (+ bundled third-party notices for libsodium/aegis/ascon/argon2/BearSSL/miniz) | Eliminates legacy `sqlcipher_flutter_libs` vs. `sqlite3_flutter_libs` duplicate symbol collisions on Xcode/iOS; supports modern SQLite ciphers (`chacha20`, `aes256cbc`, `sqlcipher` compat) | **Preferred candidate (Proposed)** — must verify Android release (R8) + iOS build hook spike in Step 5 |
| **`sqlcipher_flutter_libs` (legacy path)** | Older Drift integration; conflicts with `sqlite3_flutter_libs` on newer Xcode/Drift | BSD-style wrapper / SQLCipher Community Open Source | Drift docs explicitly note it is no longer needed on `drift >= 2.32` | Not recommended for greenfield app |
| **`encrypted_drift` + `sqflite_sqlcipher`** | Separate `sqflite`-based executor path | Open source | Requires Android ProGuard rules, older sqflite stack, less direct native Drift feature parity | Fallback only if `sqlite3mc` build hook fails spike |
| **SQLCipher Commercial Edition** | Supported via commercial binaries | Paid commercial license | Strong audited enterprise option, unnecessary cost/complexity for indie offline-first launch unless required | Deferred |

## Encryption Layer Stack

1. **At-rest Database Encryption:** `sqlite3mc` encrypting the entire `ascend.db` file (tables, indexes, reflections, meal logs, workout history, Smart Import drafts). Use **default modern AEAD/cipher scheme verified by `sqlite3mc` docs** (do not invent custom cipher settings).
2. **Database Key Protection:** 256-bit random Data Encryption Key (DEK) generated on device via OS CSPRNG, stored strictly via `flutter_secure_storage` (`Android Keystore` / `Apple Keychain`). See [[KEY_MANAGEMENT_ARCHITECTURE]].
3. **Backup Encryption:** Separate portable passphrase-based container using **`Argon2id` + `AES-256-GCM`** via `cryptography` (+ `cryptography_flutter` platform acceleration). See [[SECURE_BACKUP_ARCHITECTURE]].
4. **Optional Profile PIN:** **Never** used as the database encryption key! Verified locally with random salt + slow/memory-hard hash (`Argon2id`) + exponential retry cooldown.

## Impact on Drift, Extensions, Migrations, Builds & Backups

- **Drift compatibility:** Standard `NativeDatabase` with `setup: (rawDb)` issuing `PRAGMA key = ...;` **before** any Drift query or schema read. (Ensure key value is hex-encoded random bytes or properly escaped SQLite pragma syntax — never concatenate raw user input!)
- **SQLite extensions / FTS:** Confirm any needed extensions (e.g., `FTS5` for offline food/reflection search) are compiled into the `sqlite3mc` build-hook binary during the Step 5 spike.
- **Migrations:** Test encrypted DB upgrades across versions; never leave an unencrypted pre-migration temp copy on disk.
- **Android & iOS builds:** Verify Dart build hooks work reliably on Windows → Android (`debug` & `release` w/ R8) and macOS/Xcode → iOS (`simulator` & `device`).
- **Backups:** Do **not** blindly copy a live encrypted DB without closing/checkpointing `WAL` — use portable passphrase-encrypted backup archives so restores work on **different devices**!

## Honest Limits — What Encryption DOES and DOES NOT Protect

| Protects Against | Does NOT Protect Against |
| :--- | :--- |
| Casual/offline extraction of `ascend.db` from a locked device, desktop file browser, or copied disk image | Malware / root / jailbreak instrumentation reading memory while the app is unlocked |
| Plaintext leakage in raw SQLite files or temp copies (when temp hygiene is followed) | Someone knowing the user's device passcode + optional profile PIN |
| Tampered backup archives (via AEAD tag verification) | Weak user-chosen backup passphrases or plaintext PDFs/CSVs the user exports/shares |

## Related Documents

- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[LOCAL_SECURITY_THREAT_MODEL]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[DATABASE_OVERVIEW]]
- [[ADR-006-database-encryption]]
