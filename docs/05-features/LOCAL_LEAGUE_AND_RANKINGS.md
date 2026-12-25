---
title: Local League and Rankings
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Local League and Rankings

## Purpose

Defines requirements for ASCEND's offline **Local League** so users on a single device (or comparing against personal historical benchmarks) get fair, transparent, safe motivation.

## Confirmed Requirements

- **Works fully offline:** Local rankings compute solely from local device data.
- **Clearly labeled as LOCAL:** UI must unmistakably distinguish **Local Rankings** (on this device) from **Global Online Rankings** (not present in the baseline offline app) so users are never misled.
- **Transparent scoring model:** Users can inspect the exact point formula, caps, and weekly/monthly breakdown.
- **Zero reward for harm:** Do **not** reward overtraining, undereating, extreme deficits, or excessive water intake.
- **Rest days are NOT failures:** Planned rest/recovery days must not penalize league standing.
- **Deterministic tie-breakers:** Exact tie-breaker order must be documented, deterministic, and reproducible across runs.
- **Privacy protection:** Never expose private daily reflections, exact body weights, detailed meal items, or personal notes inside ranking views.

## Proposed Scoring Principles (Not Finalized)

- Score based on **balanced daily adherence capped at 100% per healthy pillar** (e.g., nutrition logging consistency, hydration within target range, workout OR planned rest day, sleep check-in).
- Because points are capped per pillar, logging extra volume or excessive water earns **zero bonus points**.
- **Illustrative tie-breaker sequence (Proposed — must be finalized in ADR):**
  1. Higher total balanced discipline score for the period.
  2. Higher number of balanced active + planned-rest days meeting baseline criteria.
  3. Higher consistency across distinct pillars (breadth over single-pillar grinding).
  4. Earlier period completion timestamp / lower profile display-name alphabetical fallback (deterministic final tie-break).
  *Alternatively, allow shared ranks (e.g., tied `#1`) instead of forcing arbitrary ordering — see Open Questions.*

## Related Documents

- [[MULTIPLE_PROFILES]]
- [[PROFILE_DATA_ISOLATION]]
- [[DISCIPLINE_CALENDAR]]
- [[ACHIEVEMENTS]]
- [[OPEN_TECHNICAL_DECISIONS]]

## Open Questions

- On a single-profile device, should Local League show *personal-best season/week comparison* (e.g., "You vs. Last Week") instead of an empty leaderboard?
- Should Local League opt-in be disabled by default for profiles belonging to minors or locked profiles?
- Prefer **shared ranks on exact ties** or a strict deterministic ordered rank?
- Exact point weights per pillar to be finalized in a dedicated ADR.
