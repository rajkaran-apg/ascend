---
title: "ADR-007: Secure Key Management"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - security
---

# ADR-007: Secure Key Management

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-007` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Step 5 Verification & Owner Approval |
| **Related Docs** | [[KEY_MANAGEMENT_ARCHITECTURE]], [[ENCRYPTION_ARCHITECTURE]], [[ANDROID_PLATFORM_ARCHITECTURE]], [[IOS_PLATFORM_ARCHITECTURE]] |

## Context

The 256-bit database encryption key (DEK) must be generated securely and protected without plaintext storage or tying encryption strength to a short user PIN.

## Requirements

- Hardware-backed wrapping where available (`Android Keystore` / `Apple Keychain`).
- Device-only key storage (no silent cloud Keychain sync that creates mismatched DB/key pairs).
- Strict separation between DEK, backup KEK (`Argon2id`), and optional profile PIN hash.
- Graceful fail-closed behavior if Keystore/Keychain access fails.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`flutter_secure_storage` (`11.x+`, BSD-3-Clause)** | Maintained wrapper over Keystore & Keychain, wide community usage | Must verify v11 options, Android Keystore edge cases, and iOS reinstall leftover-key behavior |
| **Custom Kotlin/Swift MethodChannel** | Full native control | Extra security-critical native code to write, audit, and maintain |
| **Deriving DB key from user PIN** | No Keystore dependency | **Rejected:** 4–6 digit PINs are trivially brute-forced offline! |

## Evaluation Criteria

Security model, maintenance, BSD-3-Clause license, offline behavior, and Android/iOS parity.

## Decision

**Proposed:** Adopt **`flutter_secure_storage` (`11.x+`)** to wrap a randomly generated 256-bit CSPRNG DEK in Android Keystore / Apple Keychain (`ThisDeviceOnly`), handling iOS reinstall orphaned keys and failing closed when an existing DB's DEK cannot be read.

## Consequences

- **Positive:** Standard OS-backed protection; PIN remains purely a salted/hashed privacy gate.
- **Negative / Trade-offs:** Device loss without a user-initiated encrypted backup causes permanent data loss (must warn users clearly).

## Risks

- Android Keystore invalidation on rare OEM/biometric resets (mitigated by keeping DB key independent of biometric enrollment invalidation where safe, and prompting encrypted backup habit).

## Open Questions

- Exact `flutter_secure_storage` v11 Android cipher options & iOS accessibility attribute confirmed during Step 5 spike.

## References

- https://pub.dev/packages/flutter_secure_storage
- `docs/06-security-privacy/KEY_MANAGEMENT_ARCHITECTURE.md`
