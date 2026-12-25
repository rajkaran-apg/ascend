---
title: "ADR-015: Encrypted Local Backup and Restore"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - security
  - database
---

# ADR-015: Encrypted Local Backup and Restore

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-015` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Step 5 Crypto Benchmark & Owner Approval |
| **Related Docs** | [[SECURE_BACKUP_ARCHITECTURE]], [[BACKUP_AND_RESTORE]], [[KEY_MANAGEMENT_ARCHITECTURE]] |

## Context

Because ASCEND has no cloud sync and binds `ascend.db`'s DEK to device-only Keystore/Keychain, users need a secure, portable, offline backup & restore mechanism to recover data or switch devices.

## Requirements

- Portable across devices (passphrase-derived key, not device DEK).
- Authenticated encryption detecting wrong passphrase, bit flips, truncation, or header tampering.
- Isolated staged validation & forward migration before live DB changes.
- Support both full-device and single-profile backup scopes cleanly.
- Standard vetted crypto libraries (Apache-2.0 / MIT).

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`.ascendbak` Container: Versioned Structured JSON + `Argon2id` + `AES-256-GCM` (`cryptography` / `cryptography_flutter`, Apache-2.0)** | Portable, single-profile capable, safe staging + forward migrations, zero WAL copy bugs, strong AEAD + memory-hard KDF | Larger backup if uncompressed (optional safe compression later); `Argon2id` speed must be tuned on mid-range Android |
| **Raw encrypted `.db` file copy** | Fast export | Ties backup to device DEK (useless on new phone unless re-keyed), WAL checkpoint risk, no single-profile export |
| **Unencrypted JSON/ZIP export** | Trivial | **Rejected:** exposes private health/reflection data in plaintext |

## Evaluation Criteria

Cross-device recoverability, cryptographic strength, restore safety, licensing (`Apache-2.0`), and mid-range mobile performance.

## Decision

**Proposed:** Adopt the versioned **`.ascendbak`** container using **`Argon2id` (RFC 9106) + `AES-256-GCM`** via **`cryptography` (+ `cryptography_flutter`)**, binding container header metadata as AAD and committing restored data only after staging validation and explicit user confirmation.

## Consequences

- **Positive:** Safe offline recovery & phone-to-phone transfer with zero cloud account.
- **Negative / Trade-offs:** Losing the user passphrase makes the backup permanently unrecoverable (must display clear warning).

## Risks

- Too-low `Argon2id` cost weakens brute-force resistance; too-high cost stalls old phones (must benchmark in Step 5!).

## Open Questions

- Approve *Import as new profile(s)* as the default safe restore mode?
- Include optional bounded gzip compression before encryption?
- Confirm tuned `Argon2id` memory/iteration parameters on mid-range Android hardware.

## References

- https://pub.dev/packages/cryptography
- https://pub.dev/packages/cryptography_flutter
- `docs/06-security-privacy/SECURE_BACKUP_ARCHITECTURE.md`
