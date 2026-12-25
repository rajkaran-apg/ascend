---
title: Database Overview
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
  - step-4
---

# Database Overview

## Purpose

Defines ASCEND's proposed local persistence architecture using **Drift + SQLite** with **`SQLite3MultipleCiphers` (`sqlite3mc`)** encryption (both **Proposed**, pending Step 5 build-hook spike — `ADR-005`, `ADR-006`). **No database code, Drift tables, or migrations are implemented in Step 4.**

## Database Design Principles

1. **Local-only authoritative store:** One device-local encrypted database holds all user records; no remote server or cloud DB required.
2. **Profile-based data isolation:** Every user-owned row carries a non-null `profile_id` foreign key with strict repository scoping and tested cascade cleanup (see [[PROFILE_DATA_ISOLATION]]).
3. **Referential integrity:** Enable SQLite `PRAGMA foreign_keys = ON;` on every connection open (including in tests and migrations!).
4. **Targeted indexes:** Index `(profile_id, local_date_key)` on time-series logs, `profile_id` foreign keys, catalog search names, and `import_job_id` — benchmark before adding speculative indexes.
5. **Migration safety:** Versioned `schemaVersion`, additive/tested forward migrations, zero silent wipes (see [[DATABASE_MIGRATION_STRATEGY]]).
6. **Historical data integrity:** Keep *planned* vs. *actual* distinct, preserve food/exercise snapshots on logged history, and recalculate aggregates accurately on edit (see [[HISTORICAL_DATA_INTEGRITY]]).
7. **Transaction safety:** Wrap multi-table mutations (Smart Import commit, profile deletion, historical meal edit, workout completion, restore swap) inside atomic SQLite transactions.
8. **Data validation:** Enforce domain constraints (non-negative quantities/durations, valid ranges) in both pure Dart domain logic **and** SQLite `CHECK` constraints where sensible.
9. **Efficient reporting queries:** Store canonical base units (grams, milliliters, seconds, kilograms) and indexed local day keys (`YYYY-MM-DD`) so daily/weekly/monthly SQL aggregations stay fast and consistent.

## Recommended Storage Topology (Proposed — `ADR-009`)

- **Recommended primary option:** **Single encrypted SQLite database** (`ascend.db`) with strict `profile_id` foreign-key ownership, centralized Drift migrations, transactional backups, and simple opted-in Local League queries.
- **Alternative retained for review:** Per-profile encrypted database files + tiny metadata DB (stronger file-level separation, higher migration & cross-profile league complexity). See [[PROFILE_DATA_ISOLATION]].
- **Seed catalogs consideration:** Consider storing read-only built-in food/exercise catalogs in versioned seed tables (with `is_custom = false` / `profile_id IS NULL`) OR a separate read-only seed DB asset so catalog updates never risk migrating user tables. *(Evaluate at Step 5.)*

## Connection & Safety Configuration (Design Only)

- Open Drift via `NativeDatabase.createInBackground` (keeps I/O off the UI isolate).
- Inside `setup(rawDb)`: apply `sqlite3mc` encryption key pragma **first**, then `PRAGMA foreign_keys = ON;`, and evaluate `WAL` journaling mode for concurrent reads/writes (note: test `WAL` checkpointing carefully before creating backups!).
- Always checkpoint/close the DB cleanly before copying/exporting raw snapshots during backup operations.

## Related Documents

- [[PROPOSED_ENTITY_RELATIONSHIPS]]
- [[PROFILE_DATA_ISOLATION]]
- [[DATABASE_MIGRATION_STRATEGY]]
- [[HISTORICAL_DATA_INTEGRITY]]
- [[ENCRYPTION_ARCHITECTURE]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[BACKUP_AND_RESTORE]]
