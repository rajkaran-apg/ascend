---
title: Achievements and Local League Wireframes
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - achievements
  - league
  - milestone-8
---

# Achievements & Local League Wireframes (`S-50`–`S-53`)

## Purpose

Defines transparent, healthy, offline-only UX for milestones and **device-local** rankings (`ADR-014`).

## Achievements (`S-50`, `S-51`)
- **Achievements Dashboard (`S-50`):** Compact progress header (*X earned*), filter chips by healthy category (`All`, `Consistency`, `Nutrition`, `Hydration`, `Training`, `Recovery & Reflection`, `Ownership`), 2-column grid (1-column on large font scale) showing **Unlocked** (full tonal accent + checkmark + earned date) and **Locked** (calm muted outline + progress bar — **zero shaming wording!**).
- **Achievement Detail Sheet (`S-51`):** Emblem, title, **exact transparent criteria**, current progress (`4 / 7 balanced days`), safety note if applicable (e.g., *"Hydration milestones cap at your daily target — excess intake earns no extra credit."*).

## Local League (`S-52`, `S-53`)
- **Unmistakable `LOCAL` Banner:** Every Local League screen displays a persistent pill/banner: **`LOCAL — On this device only (not a global online leaderboard)`**.
- **Single-Profile vs. Multi-Profile View (`S-52`):**
  - *1 opted-in profile:* Clean **Personal Benchmark** view (*"This week vs. Last week"*), avoiding an empty awkward leaderboard!
  - *2+ opted-in profiles:* Transparent ranked list showing alias, original avatar, period selector (`This Week` / `This Month`), capped score (e.g., `575 / 700 pts`), and calm shared-rank tie indicator (`T-1` if proposed shared-rank rule is approved). **Never displays private reflections, exact body weights, or meal contents!**
- **Scoring Breakdown & Tie-Breaker Sheet (`S-53`):** Plain-language table explaining proposed `25 / 25 / 25 / 25` capped daily points (Nutrition logged, Hydration up to 100%, Workout **or Planned Rest Day**, Sleep check-in → **max 100 pts/day**), zero bonus for excess water/overtraining, and exact tie-breaker order. Includes quick privacy link to toggle *Include my profile in Local League*.

## Low-Fidelity Wireframe
See `design/ui-ux/wireframes/05-insights-settings-states.md` (`S-50`–`S-53`).

## Related Documents
- [[ACHIEVEMENTS]]
- [[LOCAL_LEAGUE_AND_RANKINGS]]
- [[ADR-014-local-league-scoring]]
- [[05-insights-settings-states]]
