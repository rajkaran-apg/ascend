---
title: Backup and Restore
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
---

# Backup and Restore

## Purpose

Specifies requirements for user-initiated, offline, encrypted local backups and reliable restore workflows — without requiring a cloud account.

## Confirmed Requirements

- Support local **encrypted** backup creation and restore.
- No mandatory cloud account or automated third-party cloud upload.
- User controls where the backup file is saved and whether to share/move it externally.
- Backups must verify integrity before committing restored data so a corrupt, truncated, or tampered file never destroys existing records.

## Proposed Backup Architecture (Not Finalized)

- **Archive format:** Versioned container holding format version, app/schema version, creation timestamp, encryption parameters/salt, integrity tag (authenticated encryption / AEAD), and encrypted payload.
- **Key strategy:** User-chosen backup passphrase (derived via a strong memory-hard KDF, e.g., Argon2id — exact algorithm/library TBD) so backups remain restorable **on a new device** where the original device's Keystore/Keychain key does not exist.
- **Passphrase warning:** Clearly warn users that ASCEND has no cloud recovery server — losing the backup passphrase means losing access to that backup.

## Restore Safety Flow

1. User selects a local backup file.
2. App checks file format, version compatibility, and size limits.
3. User enters backup passphrase.
4. App decrypts and verifies integrity into an **isolated staging area** (never directly overwriting the live database).
5. App validates schema compatibility and runs any needed forward migrations on the staged copy.
6. App shows summary preview (profile count, date range, restore mode: *add* vs. *replace*) and asks for explicit confirmation.
7. Atomic swap/import commits changes; if anything fails, live data remains completely untouched.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[DATA_ENCRYPTION]]
- [[LOCAL_DATA_SECURITY]]
- [[OFFLINE_FIRST_ARCHITECTURE]]
- [[OPEN_TECHNICAL_DECISIONS]]

## Open Questions

- Should backups support **per-profile export** as well as **full-device multi-profile export**?
- Should backups include user-attached Smart Import source files or only the structured records derived from them?
- What is the proposed KDF and AEAD cipher choice (pending library availability and performance testing on mid-range Android devices)?
- Should restore support merging into existing profiles (requiring conflict rules) or start with clean *replace / import as new profile* modes?
