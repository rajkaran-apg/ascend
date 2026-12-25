---
title: Database Migration Strategy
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

# Database Migration Strategy

## Purpose

Establishes how ASCEND evolves its Drift + SQLite schema safely across app updates **without losing, corrupting, or silently resetting user data** (especially important because there is no cloud copy to re-download!).

## Core Principles

1. **Integer `schemaVersion`:** Independent of marketing version (`1.0.0`, `1.1.0`, etc.). Incremented on every structural change.
2. **Forward-only, non-destructive migrations:** Never use `destructiveFallback` or drop-and-recreate in production builds!
3. **Pre-migration safety snapshot (local encrypted copy):** Before applying a schema migration from version `N` → `N+1` on an existing DB, write a temporary encrypted copy of the pre-migration DB inside app-private storage (checking available free disk space first!). On failure, roll back transaction / preserve the untouched pre-migration copy and show a calm recovery screen.
4. **Atomic execution:** Run schema changes inside SQLite transaction boundaries (where supported by SQLite DDL) and verify `PRAGMA foreign_key_check;` after migration completes.
5. **Compatibility with `sqlite3mc`:** Because the DB is encrypted, the encryption key pragma must run **before** Drift inspects `user_version` or executes any migration step.
6. **Backward compatibility for encrypted backups:** Older backup containers carry their original `schema_version` inside metadata so restores into a newer app run the exact same tested forward-migration chain inside an **isolated staging DB** before touching live data!

## Standard Migration Workflow (Step 5+)

1. Define the new Drift table/column/index changes.
2. Export Drift schema snapshots (e.g., `drift_dev schema dump`) for every released `schemaVersion` under test fixtures.
3. Implement `from → to` step migration using Drift's `stepByStep` migration helper.
4. Write automated migration tests upgrading from **every previously shipped schema version** seeded with realistic multi-profile data (including historical meals, workouts, reflections, and drafts).
5. Test upgrading on **real encrypted `sqlite3mc` databases** — not only unencrypted in-memory SQLite!
6. Delete temporary pre-migration rollback snapshot only after integrity verification succeeds.

## Dangerous Migration Cases to Guard Against

- Changing nullable/non-null columns (requires SQLite table-rebuild pattern preserving FKs and indexes!).
- Altering unit representations (e.g., scaling stored floats to integers) — requires deterministic rounding verification.
- Running migrations when the device has very low free disk space — check available space before snapshot + table rebuild.
- App killed mid-migration — leaving the untouched pre-migration encrypted copy prevents silent loss.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[ENCRYPTION_ARCHITECTURE]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[ERROR_HANDLING_ARCHITECTURE]]
- [[ARCHITECTURE_TESTING_STRATEGY]]
