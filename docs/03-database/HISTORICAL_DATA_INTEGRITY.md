---
title: Historical Data Integrity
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

# Historical Data Integrity

## Purpose

Guarantees that editing past nutrition, hydration, workout, sleep, or reflection records stays accurate, auditable, and consistent across every screen, calendar day, streak, Local League standing, and exported report.

## Authoritative vs. Derived Data Strategy

| Data Type | Storage Strategy | Why |
| :--- | :--- | :--- |
| **Raw logs** (`consumed_meal_items`, `hydration_entries`, `workout_sessions/sets`, `sleep_records`, `recovery_records`, `daily_reflections`, `rest_day_entries`) | **Authoritative source of truth** | Always editable by the user |
| **Daily totals & meal slots** | **Computed dynamically** via indexed SQL / Drift reactive streams | Fast on SQLite mobile datasets; **zero drift** after edits! |
| **Weekly / Monthly reports & Discipline Calendar** | **Computed dynamically first** (revisit optional caching only if profiling shows > ~100–200 ms latency) | Eliminates stale cache bugs across historical edits |
| **Optional `ranking_snapshots`** (future optimization) | If introduced later for large multi-year history: tag with `computed_from_revision` + `dirty` flag invalidated on any edit within `[period_start, period_end]` | Explicit invalidation rule ensures snapshots never lie |

## Core Integrity Rules

1. **Snapshot historical catalog attributes on log creation:**
   - When logging a meal, snapshot `food_name`, serving label, grams, and known macro values onto `consumed_meal_items` *(proposed `OTD-016` — confirms best UX)*.
   - Editing a custom food definition today updates **future** logs — it does not silently rewrite last month's nutrition history unless the user explicitly chooses *"Update past logs"*.
   - Deleting a custom food or exercise never breaks past sessions/meals because names and logged metrics remain intact (use `ON DELETE SET NULL` for catalog FK references on historical rows!).
2. **Effective-dated goals:**
   - `hydration_goals` (and nutrition targets) store `effective_from_date` so raising today's goal doesn't retroactively mark last month's days as incomplete.
3. **Never coerce unknown data to zero:**
   - Store `NULL` when a nutrient (e.g., fiber/protein from an imported file) or sleep time is unknown. Reports label partial totals clearly (*"Partial data — X entries missing protein"*).
4. **Canonical units + timezone-safe attribution:**
   - Store canonical base units (`g`, `ml`, `kg`, `sec`) to avoid repeated `kg ↔ lb` rounding drift on edits.
   - Store `local_date_key` (`YYYY-MM-DD`) at the time of logging so traveling across time zones keeps historical days pinned where the user lived them.
5. **Cascade invalidation on historical edit:**
   - Editing or deleting a record for date `D` triggers atomic DB write → reactive stream update → invalidation of affected `home` summaries, `discipline_calendar` month, `achievements`, `league` period standings, `reports` aggregations, and `widgets` (if `D` is today).
6. **Achievement policy on edits (open question):**
   - Document clearly in UI whether deleting an erroneous entry recalculates/revokes an earned badge or preserves earned milestones once reached.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[PROPOSED_ENTITY_RELATIONSHIPS]]
- [[ANALYTICS_ARCHITECTURE]]
- [[LOCAL_DATA_FLOW]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
