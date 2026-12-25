---
title: "ADR-005: Drift and SQLite for Local Persistence"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - database
---

# ADR-005: Drift and SQLite for Local Persistence

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-005` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval & Step 5 Build Spike |
| **Related Docs** | [[DATABASE_OVERVIEW]], [[DATABASE_MIGRATION_STRATEGY]], [[ENCRYPTION_ARCHITECTURE]], [[TECHNOLOGY_STACK]] |

## Context

ASCEND stores rich relational data (profiles, foods/servings, meal plans vs. consumed logs, workout plans vs. sessions/sets, hydration, sleep/recovery, reflections, rest days, achievements, Smart Import drafts) and needs fast aggregations, strict foreign-key cascades, reactive streams, and reliable forward migrations offline.

## Requirements

- Relational integrity (`FOREIGN KEY`, `ON DELETE CASCADE`, `CHECK`).
- Type-safe queries & parameterized SQL (SQL-injection safety).
- Reactive query streams for UI updates.
- Mature migration tooling + schema dump testing.
- Compatibility with maintained SQLite encryption (`sqlite3mc`).
- Permissive license & active maintenance.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`drift` (`2.32+`/`2.35.x`, MIT) + SQLite** | Type-safe SQL/Dart, reactive streams, step migrations, official `sqlite3mc` build-hook support | Uses `build_runner` codegen |
| **`sqflite` (MIT)** | Simple, ubiquitous | Manual raw SQL strings, weaker compile-time safety, separate encryption stack |
| **Isar / ObjectBox / Hive** | Fast NoSQL object storage | Less suited for complex relational joins, FK cascades, and `SUM`/`GROUP BY` reporting; varying maintenance/encryption maturity |

## Evaluation Criteria

Relational reporting strength, migration safety, encryption integration, active maintenance, and MIT license.

## Decision

**Proposed:** Adopt **`drift` (`>= 2.32.0`) + SQLite** pending a Step 5 build spike confirming clean integration with `sqlite3mc` (`ADR-006`) on Android release (R8) and iOS (Xcode/CI).

## Consequences

- **Positive:** Strongest relational safety, reactive UI integration, and mature migration test helpers.
- **Negative / Trade-offs:** Adds `drift_dev` / `build_runner` build step during development.

## Risks

- Build-hook compatibility issues across Dart/Flutter/Xcode versions (must spike first before accepting!).

## Open Questions

- Does `drift >= 2.32` + `sqlite3mc` build cleanly in Step 5 on Windows Android + macOS/CI iOS?
- Seed catalog in same DB vs. separate read-only seed DB asset?

## References

- https://drift.simonbinder.eu/
- https://pub.dev/packages/drift
