---
title: "ADR-006: Database Encryption Solution (SQLite3MultipleCiphers)"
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

# ADR-006: Database Encryption Solution (`SQLite3MultipleCiphers`)

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-006` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Step 5 Build Spike & Security Verification |
| **Related Docs** | [[ENCRYPTION_ARCHITECTURE]], [[KEY_MANAGEMENT_ARCHITECTURE]], [[DATABASE_OVERVIEW]] |

## Context

ASCEND stores sensitive personal fitness, nutrition, hydration, sleep, and private daily reflection records on-device. Data must be encrypted at rest using a maintained, well-reviewed SQLite encryption solution compatible with Drift on Android and iOS.

## Requirements

- Full-database encryption at rest (tables, indexes, reflections, drafts).
- Active maintenance and standard cryptographic primitives (zero custom crypto).
- Clean Drift + Android + iOS builds without duplicate symbol errors.
- Acceptable commercial/open-source licensing.
- Verified compatibility with SQLite FTS5/extensions if needed and migrations.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`SQLite3MultipleCiphers` (`sqlite3mc`) via Drift `>= 2.32` / `sqlite3 >= 3.x` build hooks** | Official modern Drift path; MIT (+ third-party notices); avoids `sqlcipher_flutter_libs` Xcode collisions | Newer Dart build-hook flow requires real Android R8 + iOS spike verification |
| **`sqlcipher_flutter_libs` (legacy)** | Historically popular | Conflicts with `sqlite3_flutter_libs` on modern Xcode/Drift; Drift docs steer away |
| **`encrypted_drift` + `sqflite_sqlcipher`** | Existing sqflite-based option | Older sqflite executor, extra ProGuard/setup complexity |
| **SQLCipher Commercial** | Enterprise support & FIPS options | Paid commercial licensing cost |

## Evaluation Criteria

Drift official support, maintenance, MIT license, build cleanliness on Android & iOS, extension support, and migration compatibility.

## Decision

**Proposed (Preferred Candidate):** **`SQLite3MultipleCiphers` (`sqlite3mc`)** enabled via `sqlite3` Dart build hooks (`hooks.user_defines.sqlite3.source: sqlite3mc`), **strictly contingent** on a passing Step 5 build & verification spike (opening encrypted DB, confirming raw DB is unreadable without key, wrong key fails closed, migration succeeds, Android release R8 & iOS build succeed).

## Consequences

- **Positive:** Clean modern Drift integration, MIT core license, avoids legacy native collisions.
- **Negative / Trade-offs:** Requires bundling `THIRD_PARTY_NOTICES.md` acknowledgments for included crypto libraries; requires verifying `sqlite3mc` default cipher/FTS5 settings.

## Risks

- Build-hook tooling friction on Windows or CI macOS. Fallback: `encrypted_drift` + `sqflite_sqlcipher`.

## Open Questions

- Does `sqlite3mc` build-hook binary include `FTS5`?
- Confirm exact recommended cipher pragma & key format (hex key string).
- Verify App Store encryption export-compliance wording (legal review).

## References

- https://drift.simonbinder.eu/platforms/encryption/
- https://github.com/utelle/SQLite3MultipleCiphers
