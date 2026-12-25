---
title: Profile Data Isolation
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
  - security
  - step-4
---

# Profile Data Isolation

## Purpose

Formalizes ASCEND's architecture for keeping multiple local profiles strictly separated across database queries, caches, notifications, widgets, Smart Import drafts, backups, and deletions (`ADR-009`).

## Architectural Evaluation

| Dimension | Option A: Single Encrypted DB + Strict `profile_id` | Option B: Separate Encrypted DB per Profile + Metadata DB |
| :--- | :--- | :--- |
| **Logical Isolation** | High *when* enforced by scoped repositories + FKs + tests | Highest (physical file separation) |
| **Foreign Key & Cascade Delete** | Native SQLite `ON DELETE CASCADE` handles all child rows atomically | Requires closing/deleting file + key + cross-DB cleanup |
| **Schema Migrations** | **Simple:** One `schemaVersion`, one tested migration path | **Complex:** Migrating N profile DBs independently (some locked/inactive!) |
| **Local League Queries** | Simple transactional query across opted-in profile rows | Requires separate projection store / attaching multiple encrypted DBs |
| **Backup & Restore** | Simple single atomic snapshot (or filtered per-profile export) | More complex multi-file archive & key orchestration |
| **Risk** | Missing `WHERE profile_id = ?` bug could leak rows | Operational drift between profile DB schema versions |

**Proposed Recommendation (`ADR-009`, status: `Proposed`):** **Option A** (Single encrypted DB with mandatory `profile_id` scoping + `ON DELETE CASCADE` + scoped repository enforcement + automated isolation tests) gives the cleanest balance of safety, reliable migrations, transactional backups, and simple Local League computation. *(Requires owner approval before Step 5.)*

## Defense-in-Depth Isolation Rules

1. **Mandatory `profile_id` column:** Every user-owned table has `profile_id TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE`. (Only read-only seed foods/exercises allow `profile_id IS NULL`, and custom-item edits check `profile_id == activeProfileId`.)
2. **Scoped repositories:** Repository constructors/methods accept explicit `profileId` — no unscoped `getAllMeals()` or `getAllReflections()` APIs exist on profile-owned repositories!
3. **Never trust UI-supplied IDs alone:** Lookups by record ID always include `AND profile_id = :activeProfileId` so even a deep-link or stale ID cannot read another profile's row.
4. **Cascade deletion checklist:** Deleting a profile executes:
   - Delete row in `profiles` inside transaction → SQLite cascades all owned nutrition, hydration, workout, sleep, recovery, reflection, rest-day, achievement, import-job, and schedule rows.
   - Delete profile-scoped temp/export files in app-private cache.
   - Cancel OS notification IDs belonging to that profile.
   - Clear/mask any home-screen widget snapshot referencing that profile.
   - Reset `activeProfileId` and dispose Riverpod caches immediately.
5. **Local League privacy fence:** League read queries project **only** `{profile_id, display_name, avatar_key, capped_period_score, tie_break_metrics}` for profiles with `league_opt_in = true`. Reflections, weights, meal details, notes, and workout loads are structurally excluded.
6. **Backup & restore scoping:** Support full-workspace backup (all profiles) and optional single-profile export (serializing only rows owned by that `profile_id`). Restore validates ownership and regenerates/remaps conflicting IDs if importing alongside existing profiles.

## How Automated Tests Prove Isolation

1. Seed **Profile A** and **Profile B** with distinct meals, hydration, workouts, sleep, reflections, rest days, achievements, and Smart Import drafts.
2. Verify every repository read/update/delete called under Profile A's scope **never** returns, modifies, or deletes Profile B's rows (including attempting direct lookup using Profile B's record ID!).
3. Verify switching `activeProfileId` in Riverpod immediately swaps all stream/controller outputs with zero stale flash.
4. Verify Local League excludes opted-out profiles and exposes zero private reflection/weight/meal fields.
5. Verify deleting Profile A leaves Profile B 100% intact while removing zero-orphan rows across every child table (`COUNT(*) == 0` for Profile A) and invoking notification/widget/temp-file cleanup stubs.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[PROPOSED_ENTITY_RELATIONSHIPS]]
- [[MULTIPLE_PROFILES]]
- [[ARCHITECTURE_TESTING_STRATEGY]]
- [[ADR-009-profile-isolation]]
