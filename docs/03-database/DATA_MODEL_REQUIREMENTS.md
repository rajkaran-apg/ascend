---
title: Data Model Requirements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
---

# Data Model Requirements

## Purpose

Captures the **requirements** that ASCEND's future data model must satisfy — deliberately avoiding a premature finalized table schema.

## Confirmed Data Modeling Requirements

1. **Profile Ownership:** Every user-generated record (nutrition, hydration, workouts, sleep, recovery, reflections, achievements, preferences, drafts) must be explicitly attributable to a single profile.
2. **Planned vs. Actual Separation:** Planned meals and actual consumed meals must be modeled separately so editing one never corrupts the other. Same principle applies to planned workout templates vs. logged workout sessions.
3. **Historical Editability & Recalculation:** Past entries (quantities, foods, sets, reps, weights, durations, hydration amounts, sleep logs) must remain editable, and derived totals/reports must reflect edits accurately.
4. **Immutable Historical Snapshots Where Appropriate:** If a user modifies a food item's macros or a workout template today, previously logged meals/sessions must not silently rewrite past facts unless the user explicitly chooses to update them. *(Exact snapshot pattern is a proposed design decision.)*
5. **Timezone-Safe Day Attribution:** Logs must distinguish the exact event timestamp from the intended local calendar day so reports, calendars, and streaks stay coherent across travel and daylight-saving changes.
6. **Rest Days as First-Class States:** Planned rest days and recovery days must be explicitly representable so calendars and scoring treat them as valid rather than missing.
7. **Draft & Uncertainty Support (Smart Import):** Imported plan items must be representable as isolated review drafts carrying provenance (source file type), confidence/uncertainty flags, and conflict markers before committing.
8. **Deterministic Ranking Inputs:** Data feeding Local League calculations must support deterministic recomputation and explicit tie-breaking.
9. **Clean Deletion & Cascades:** Deleting a profile must cleanly remove or tombstone all profile-scoped records, drafts, caches, and notification links without affecting other profiles.
10. **Schema Evolution & Migrations:** Data model must include versioned, tested, reversible-or-safe forward migrations so app updates never destroy existing user data.
11. **Soft-Delete / Undo Consideration (Proposed):** Evaluate whether short-term undo for accidental deletions requires transient recovery flags without retaining deleted data longer than expected after permanent delete.

## Proposed Design Decisions (Not Finalized)

- Using UUID/ULID primary keys (vs. auto-increment integers) to simplify future backup merge/import without ID collisions.
- Storing nutrition and measurement quantities in canonical base units (e.g., grams, milliliters, seconds) and converting for display (`metric`/`imperial`).
- Storing derived analytics as computed queries first, introducing materialized caches only if profiling reveals bottlenecks.
- Keeping raw reflections and notes excluded from any shared/ranking projection layer.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[PROFILE_DATA_ISOLATION]]
- [[NUTRITION]]
- [[WORKOUTS]]
- [[SMART_IMPORT]]

## Open Questions

- Should canonical measurement precision be integer-based (e.g., grams/ml/tenths) or decimal/floating-point with strict rounding rules?
- When a user edits a custom food item, should past meal logs keep their original snapshot values by default?
- How should partial/unknown nutrition values (e.g., calories known, protein unknown from an import) be represented without silently defaulting to `0`?
