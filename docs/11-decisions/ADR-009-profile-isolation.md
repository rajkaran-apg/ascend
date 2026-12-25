---
title: "ADR-009: Multi-Profile Data Isolation Strategy"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - database
  - security
---

# ADR-009: Multi-Profile Data Isolation Strategy

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-009` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval |
| **Related Docs** | [[PROFILE_DATA_ISOLATION]], [[PROPOSED_ENTITY_RELATIONSHIPS]], [[MULTIPLE_PROFILES]] |

## Context

ASCEND supports multiple local profiles on shared devices without email/phone registration. Every profile's personal records, drafts, reflections, reminders, and settings must remain isolated and cleanly deletable.

## Requirements

- Zero cross-profile reads, edits, or deletions.
- Clean cascade removal on profile deletion (DB rows, temp files, notifications, widget snapshots).
- Reliable schema migrations across all profiles.
- Straightforward opted-in Local League aggregation without exposing private fields.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Option A — Single Encrypted DB + Mandatory `profile_id` + `ON DELETE CASCADE`** | Simple migrations, atomic backups, clean Local League queries, native FK cascades | Requires disciplined repository scoping + automated isolation tests |
| **Option B — Separate Encrypted DB per Profile + Metadata DB** | Physical file-level separation, trivial file+key wipe | Complex N-database migrations (esp. locked/inactive profiles), harder Local League queries & full backups |

## Evaluation Criteria

Isolation strength, migration reliability, deletion cleanliness, Local League ergonomics, and maintenance complexity.

## Decision

**Proposed (Recommended):** **Option A** — single encrypted DB (`ascend.db`) with mandatory `profile_id TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE` on all user-owned tables, scoped repositories (no unscoped getters), Riverpod `activeProfileId` invalidation, and mandatory automated isolation tests (`ARCHITECTURE_TESTING_STRATEGY.md`).

## Consequences

- **Positive:** One migration path, atomic transactions, clean opted-in Local League reads, simple full & per-profile backup exports.
- **Negative / Trade-offs:** Must enforce `WHERE profile_id = ?` discipline everywhere via repository design and isolation tests.

## Risks

- A missed `profile_id` filter could leak records (mitigated by mandatory repository constructor scoping + forged-ID isolation tests).

## Open Questions

- Does the project owner approve **Option A**, or prefer Option B's physical file separation despite migration complexity?

## References

- `docs/03-database/PROFILE_DATA_ISOLATION.md`
