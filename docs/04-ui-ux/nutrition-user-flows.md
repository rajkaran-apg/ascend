---
title: Nutrition User Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - nutrition
  - milestone-8
---

# Nutrition User Flows

## Purpose

Defines offline UX flows for nutrition planning, **strict Planned vs. Actual separation**, editing, custom foods, history, and summaries (`S-23`–`S-29`).

## Core Flow: Planned Meal ≠ Consumed Meal

```mermaid
flowchart LR
    Plan["Meal Plan (PLANNED)\nDashed Outline · 'Planned' Badge"] -- User Taps 'Mark Eaten' --> Sheet["S-28 Confirm / Edit Sheet\n(Adjust Qty, Swap Food, or Remove)"]
    Sheet -- Confirm --> Actual["Daily Food Log (ACTUAL)\nSolid Fill · 'Consumed' Badge"]
    Actual -- Edit Past Day --> Recalc["Reports, Calendar & Totals\nRecalculate Immediately"]
```

- **A planned meal never automatically becomes a consumed meal.**
- Skipping a planned meal simply leaves it unconfirmed — zero guilt messaging!

## Screen-Level Flow Summaries
- **Nutrition Dashboard (`S-23`):** Segmented toggle (`Today` / `Plans` / `Summaries`), concise totals bar noting *"Estimated values — not medical precision"*, explicit `—` / *Unknown* markers for missing nutrients, quick `+ Log food` and `Import meal plan` (`S-15`).
- **Daily Food Log & History (`S-24`):** Date strip allowing jumps to any past date; separate `Planned` vs. `Logged` sections per meal slot (`Breakfast`, `Lunch`, `Dinner`, `Snacks`); tap any entry to edit quantity or delete (with Undo snackbar).
- **Meal Plan List & Builder (`S-25`):** Manage reusable meal templates without mutating past logs; copy day templates forward.
- **Search Local Food DB (`S-26`):** Instant offline search across bundled seed + custom foods (labeled `Seed` vs `Custom`), clear empty state with **Create custom food** CTA.
- **Create / Edit Custom Food (`S-27`):** Name, serving size/unit, optional calories/protein/carbs/fat/fiber — **nullable optional fields** so users aren't forced to invent unknown macros! Editing a custom food clarifies: *"Updates future logs only; past logged entries stay preserved."*
- **Meal Item Details / Confirm / Edit (`S-28`):** Adjust serving count, unit, slot, optional note, confirm planned → actual, or delete.
- **Weekly / Monthly Summaries (`S-29`):** Averages calculated only across logged days (`N of M days logged`), explicit completeness warnings for missing macro entries, zero punitive deficit banners.

## Related Documents
- [[NUTRITION]]
- [[HISTORICAL_DATA_INTEGRITY]]
- [[03-core-tracking]]
