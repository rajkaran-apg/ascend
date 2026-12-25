---
title: Secure Backup Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
  - database
  - step-4
---

# Secure Backup Architecture

## Purpose

Defines ASCEND's portable, offline, authenticated **encrypted backup and restore architecture** (`ADR-015`) so users can move or recover data across devices without any cloud account.

## Why Backups Cannot Rely on the Device DEK

The main `ascend.db` key lives inside hardware-bound **Android Keystore / Apple Keychain** (non-transferable across devices). Therefore, a portable backup **must** be encrypted under a **user-chosen passphrase** using a strong memory-hard KDF so it can be restored safely on a brand-new phone.

## Proposed Backup Container Format (`.ascendbak`)

| Segment | Contents | Protected By |
| :--- | :--- | :--- |
| **Header (Unencrypted Metadata)** | Magic bytes (`ASCBAK`), container format version, app version, DB `schema_version`, scope (`full` or `single_profile`), KDF ID (`Argon2id`) + salt + tuned cost params, AEAD ID (`AES-256-GCM`) + random 96-bit nonce | **Authenticated as AAD** (tampering with header invalidates GCM tag!) |
| **Encrypted Payload** | Canonical versioned JSON/structured snapshot (gzip-compressed *before* encrypt only if safe size bounds apply — evaluate compression vs. simple raw JSON) holding selected tables (never Keystore DEKs or raw Smart Import temp files!) | **`AES-256-GCM` ciphertext** |
| **Authentication Tag** | 128-bit GCM integrity tag | Rejects wrong passphrase, bit flips, truncation, or header tampering |

> **Why structured snapshot vs. raw `.db` file?** A versioned structured payload allows both **full-device restore** AND **single-profile import/restore** (remapping IDs cleanly to avoid collisions!), avoids live `WAL`/checkpoint corruption bugs, and runs cleanly through Drift validation + forward migrations!

## Cryptography Parameters (To Benchmark in Step 5)

- Library candidate: `cryptography` (+ `cryptography_flutter` for native platform acceleration, Apache-2.0).
- KDF: **`Argon2id`** (RFC 9106) — tune memory/iterations on a mid-range Android device so derivation takes ~0.5–1.5 s (strong resistance without freezing UX; run inside a background isolate!).
- Cipher: **`AES-256-GCM`** with fresh CSPRNG 96-bit nonce on every backup.
- Minimum passphrase guidance: warn strongly against weak/short passphrases; clearly warn **no cloud recovery exists — losing the passphrase makes the backup unrecoverable**.

## Safe Restore Workflow (Fail-Safe Staging)

```mermaid
flowchart LR
    Pick["Select .ascendbak"] --> Header["Validate Magic, Version & Max Size"]
    Header --> Pass["User Enters Passphrase"]
    Pass --> Derive["Argon2id Derive Key (Isolate)"]
    Derive --> Auth["AES-256-GCM Decrypt + Verify Tag + AAD"]
    Auth -- Fail --> Abort["Reject Cleanly\n(Live DB Untouched)"]
    Auth -- OK --> Stage["Validate JSON + Forward-Migrate in Staging Temp DB"]
    Stage --> Preview["Show Summary Preview & Restore Mode"]
    Preview -- Confirm --> Commit["Atomic Transaction Commit to Live DB"]
    Commit --> Clean["Delete Staged Temp Files + Re-index State"]
```

## Security Safeguards

- Strict **size caps** on archive & decompressed payload (prevents zip-bomb OOM if compression is used).
- Never overwrite the live DB directly while decrypting or validating.
- Never log the backup passphrase or decrypted payload.
- Offer clean restore modes: *Import as new profile(s)* (default safe choice when profiles already exist!) vs. *Replace workspace* (explicit destructive warning + double confirmation).
- Cancel/failure always wipes staging temp files.

## Related Documents

- [[BACKUP_AND_RESTORE]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[DATABASE_MIGRATION_STRATEGY]]
- [[ERROR_HANDLING_ARCHITECTURE]]
- [[ADR-015-backup-and-restore]]
