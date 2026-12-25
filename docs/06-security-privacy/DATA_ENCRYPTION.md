---
title: Data Encryption
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
---

# Data Encryption

## Purpose

Documents ASCEND's proposed encryption approach for local persistence, key protection, backups, and optional profile PINs.

> **Status Note:** Proposed security architecture — no cryptographic libraries are selected or implemented yet. Must be reviewed and tested before production release.

## Encryption Scopes

| Data Category | Protection Goal | Proposed Mechanism | Status |
| :--- | :--- | :--- | :--- |
| **Local Database** | Encrypt all stored health, nutrition, workout, sleep, and journal records at rest | Maintained SQLite encryption solution (e.g., SQLCipher via verified Drift-compatible binding) | **Open** — package/maintenance verification needed |
| **Database Key Material** | Prevent plaintext key storage & resist offline extraction | Cryptographically random 256-bit key generated on device, wrapped/stored using **Android Keystore** / **Apple Keychain** | Proposed |
| **Encrypted Backups** | Portable across devices without relying on device-bound keys | Authenticated encryption (AEAD, e.g., AES-256-GCM or ChaCha20-Poly1305) + memory-hard passphrase KDF (e.g., Argon2id) | **Open** — verify library & mid-range performance |
| **Optional Profile PIN** | Avoid storing reversible PINs | Unique random salt + slow/memory-hard hash + rate-limiting / lockout policy | Proposed |
| **Temp Imports / Exports** | Avoid long-lived plaintext artifacts | App-private cache storage + immediate cleanup after import/export completes | Proposed |

## Rules (Confirmed & Proposed)

- **Never invent custom cryptography.** Use well-reviewed, actively maintained standard algorithms and libraries.
- **Never hardcode keys, salts, or IVs** in source code, assets, or config files.
- **Generate unique salts/nonces** using a cryptographically secure random number generator (CSPRNG).
- **Never log** keys, passphrases, PINs, or decrypted payload fragments.
- **Document key-loss consequences honestly:** No cloud server means lost backup passphrases cannot be recovered by ASCEND.

## Related Documents

- [[LOCAL_DATA_SECURITY]]
- [[LOCAL_STORAGE_SECURITY]]
- [[BACKUP_AND_RESTORE]]
- [[THREAT_MODEL]]
- [[SECURITY_TESTING]]
- [[OPEN_TECHNICAL_DECISIONS]]

## Open Questions

- Which maintained SQLite encryption package passes build, licensing, and performance checks for both Android and iOS?
- On Android devices with StrongBox vs. TEE vs. software Keystore fallback, what behavior should occur if keystore keys are invalidated (e.g., after biometric enrollment reset)?
- Should the database encryption key be **app-wide** or **per-profile** (tied to the Option A vs. Option B decision in [[PROFILE_DATA_ISOLATION]])?
