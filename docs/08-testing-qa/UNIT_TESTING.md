---
title: Unit Testing
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
---

# Unit Testing

## Purpose

Outlines what must be covered by fast, deterministic unit tests under `app/mobile/test/unit/` once application development begins.

## Priority Unit Test Domains

- **Nutrition calculations:** Planned vs. actual separation, quantity scaling, unit conversion rounding, unknown macro preservation (never coerced to `0`), historical edit recalculation.
- **Hydration logic:** Goal customization, reminder window scheduling calculations, quiet-hour suppression, **hard cap ensuring excessive water never adds bonus score/achievements**.
- **Workouts & recommendations:** Set/rep/weight/duration aggregation, metric/imperial conversion without drift, transparent local rules-based insights.
- **Sleep & Recovery:** Overnight bedtime-to-wake duration crossing midnight, DST boundary handling, subjective recovery summaries.
- **Discipline Calendar & Achievements:** Planned rest day preserves consistency (never treated as failure), historical edit updates status, healthy-only milestone criteria.
- **Local League & Rankings:** Deterministic scoring, pillar caps, identical results on repeated runs, documented tie-breaker ordering.
- **Smart Import parsers:** Valid files, malformed files, partial rows, missing units, duplicate conflicts, uncertainty flagging, zero silent fabrication.
- **Security / Crypto helpers:** Validation logic, CSV formula neutralization, backup metadata validation, filename/path sanitization.
- **Date & Timezone helpers:** Local day attribution across travel/DST changes.

## Conventions (Proposed)

- Pure Dart tests with injected fake clocks/repositories so tests never depend on wall-clock time or OS APIs.
- Use shared sanitized fixtures under `app/mobile/test/fixtures/`.

## Related Documents

- [[TESTING_STRATEGY]]
- [[ARCHITECTURE_PRINCIPLES]]
- [[INTEGRATION_TESTING]]

## Open Questions

- Will property-based testing be helpful for unit conversion round-trips and Local League tie-breaker determinism?
