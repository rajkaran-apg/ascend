---
title: Local Data Security
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
  - security
---

# Local Data Security

## Purpose

Defines database-specific security requirements for protecting locally persisted ASCEND data at rest, in memory, and during maintenance operations.

## Security Requirements (Confirmed Direction)

- **Encryption at rest:** Local database content must be encrypted using a maintained, peer-reviewed encryption solution (exact package selection pending — see [[DATA_ENCRYPTION]]).
- **Protected key management:** Encryption keys must never be hardcoded, stored in plaintext config files, or logged; protect key material using **Android Keystore** and **Apple Keychain**.
- **No plaintext spillover:** Avoid leaving decrypted copies of the database, raw reflection entries, or imported plan documents inside unprotected shared storage, temp caches, or OS logs.
- **OS backup hygiene:** Prevent unintended unencrypted OS cloud backups (e.g., Android Auto Backup / iCloud device backup) from exposing plaintext temp files or mismatched encrypted DBs without their wrapped key. *(Exact platform configuration pending verification.)*
- **Clean deletion:** Profile deletion must remove database records, temp exports, Smart Import staging files, and notification payloads belonging to that profile. Note that solid-state storage wear leveling limits forensic zero-fill guarantees — document this honestly rather than overclaiming.
- **Optional profile lock:** Consider optional PIN/biometric lock for shared-device privacy (proposed).

## Operational Considerations (Proposed)

- Run database encryption/decryption and migrations inside controlled startup bootstrap with safe error handling if keystore access fails or the device was just unlocked.
- Use parameterized queries exclusively (supported by Drift) to prevent SQL injection, especially on imported strings and user notes.
- Guard temporary export files (PDF/CSV) and Smart Import copies inside app-private cache and delete them promptly after completion/cancellation.
- Avoid placing sensitive health or journal details in app-switcher screenshots or notification previews where possible.

## Related Documents

- [[DATA_ENCRYPTION]]
- [[LOCAL_STORAGE_SECURITY]]
- [[THREAT_MODEL]]
- [[SECURITY_TESTING]]
- [[PROFILE_DATA_ISOLATION]]

## Open Questions

- How should ASCEND handle OS-level device-to-device transfer when a database encryption key is hardware-bound in Keystore/Keychain (non-transferable)? *(Expected answer: rely on explicit user-initiated encrypted backup/restore.)*
- Should app-switcher privacy blur be enabled globally or only when a profile lock is configured?
