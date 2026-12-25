---
title: Workouts
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Workouts

## Purpose

Defines requirements for planning, logging, editing, and analyzing workouts offline with transparent, local rules-based recommendations.

## Confirmed Requirements

- **Detailed logging:** Support recording exercises, sets, repetitions, weights, durations, rest periods, and session/exercise notes.
- **Historical edits:** Users can edit or delete past workout sessions and entries, recalculating dependent history, calendar, and analytics reports.
- **Transparent local rules-based recommendations:** Provide understandable, deterministic, on-device insights (no cloud AI or opaque black-box scoring) — users can see *why* a suggestion appeared.
- **Offline reliability:** Full workout logging, timers, and plan viewing work reliably in gyms with zero signal.
- **Safety:** Never reward overtraining or ignore recovery/rest days.

## Proposed Capabilities

- Reusable workout plans, splits, and exercise templates (separate from completed session logs).
- Built-in offline exercise catalog + user custom exercises (supporting weighted, bodyweight, timed, distance, and mobility exercises).
- Active workout session mode with built-in rest timer (with optional local chime/haptic alert).
- Previous-session reference shown inline during logging.
- Simple rules-based suggestions (e.g., noting when a user consistently completed top-end reps across recent sessions, or reminding of scheduled rest when recovery is reported low) — always user-overridable and clearly labeled as non-medical.
- Integration with Smart Plan Import ([[SMART_IMPORT]]).

## Key Edge Cases

- App closed or backgrounded mid-workout: active draft session must persist safely so progress is never lost.
- Switching units (kg ↔ lb) must preserve accurate stored values and avoid rounding drift across repeated edits.
- Mixed exercise types (e.g., plank duration vs. barbell sets/reps vs. cardio interval).

## Related Documents

- [[SLEEP_AND_RECOVERY]]
- [[DISCIPLINE_CALENDAR]]
- [[SMART_IMPORT]]
- [[ANALYTICS_AND_REPORTS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]

## Open Questions

- Should warm-up, drop, and failure set tags be included in v1.0?
- Which exact rules-based progression formulas should be documented and reviewed before implementation?
- How should partial/aborted workouts appear on the Discipline Calendar?
