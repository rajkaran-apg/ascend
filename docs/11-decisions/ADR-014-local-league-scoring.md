---
title: "ADR-014: Local League Scoring and Deterministic Tie-Breakers"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - features
---

# ADR-014: Local League Scoring and Deterministic Tie-Breakers

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-014` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval |
| **Related Docs** | [[LOCAL_LEAGUE_AND_RANKINGS]], [[PROFILE_DATA_ISOLATION]], [[DISCIPLINE_CALENDAR]] |

## Context

ASCEND includes an offline **Local League** for motivation across local profiles on the same device (or personal historical self-comparison on single-profile devices). Scoring must be transparent, deterministic, privacy-safe, and **never reward harmful behaviors**.

## Requirements

- Clearly labeled **Local** (never confused with global online rankings).
- Zero reward for overtraining, undereating, extreme deficits, or excessive water intake.
- Planned rest/recovery days receive full fair credit — never treated as failures.
- Private data (reflections, exact weights, detailed meal contents) structurally excluded.
- Identical inputs always yield identical deterministic rankings and tie-breakers.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Capped Balanced Daily Points (max 100 pts/day across healthy pillars)** | Impossible to grind excess water/workouts; rewards balance & rest days equally; easy to explain | Requires owner sign-off on exact pillar weights & tie-break preference |
| **Uncapped Volume / Streak-Only Score** | Simple | **Rejected:** incentivizes overtraining, overhydration, and hiding needed rest days |

## Evaluation Criteria

Health safety, transparency, determinism, privacy, and fair treatment of rest days.

## Decision

**Proposed:** Capped balanced daily adherence scoring inside pure Dart `domain/` rules (illustrative starting point for owner approval: Nutrition logged `25 pts`, Hydration in target range capped at 100% `25 pts`, Planned Workout completed **OR** Planned Rest Day `25 pts`, Sleep check-in logged `25 pts` → **max 100 pts/day**; zero bonus above caps). Tie-breaker order proposed: (1) total capped period score, (2) balanced days meeting all active pillars, (3) distinct-pillar breadth, (4) shared rank on exact tie *(recommended for fairness vs. arbitrary alphabetical sorting — confirm with owner)*.

## Consequences

- **Positive:** Fully explainable, zero toxic incentives, deterministic & unit-testable.
- **Negative / Trade-offs:** Single-profile users see *"You vs. Last Period"* self-benchmark instead of a multi-person leaderboard.

## Risks

- Minors/private profiles appearing unexpectedly (mitigated by explicit `league_opt_in` toggle).

## Open Questions

- Approve the illustrative `25 / 25 / 25 / 25` capped weights or adjust?
- Confirm **shared ranks** vs. strict total ordering on exact ties?
- Default `league_opt_in` to `false` for minor/locked profiles?

## References

- `docs/05-features/LOCAL_LEAGUE_AND_RANKINGS.md`
