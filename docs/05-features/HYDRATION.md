---
title: Hydration
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Hydration

## Purpose

Defines requirements for offline hydration tracking and customizable local water reminders.

## Confirmed Requirements

- **Customizable hydration goals:** Users configure their own daily water target (and preferred units, e.g., ml/oz/glasses).
- **Customizable local reminders:** Users control frequency, active time window, quiet hours, and enable/disable toggles — scheduled locally with no server push.
- **No reward for excessive water consumption:** Achievements, streaks, discipline scores, and Local League points must cap at the healthy target range and **never** reward drinking excessive amounts beyond configured healthy bounds.
- **Historical editing & recalculation:** Users can edit or remove past water logs, updating daily/weekly/monthly hydration and combined reports.

## Proposed Capabilities

- Fast one-tap quick-add presets (e.g., 200 ml, 250 ml, 500 ml, custom bottle size).
- Neutral informational notice if a user sets an unusually high or very low daily goal, reminding them to consult a qualified professional if unsure.
- Smart reminder quiet behavior (e.g., skip nagging once daily goal is met, respect sleep/quiet windows).
- Optional home-screen widget quick-add (see [[HOME_SCREEN_WIDGETS]]).

## Health & Safety Guardrails

- Excessive hydration (overhydration/hyponatremia risk) is never gamified.
- Do not prescribe medical fluid requirements — present suggested ranges (if any) only as general informational context pending review (see [[HEALTH_AND_FITNESS_DISCLAIMERS]]).

## Related Documents

- [[NOTIFICATIONS]]
- [[ANALYTICS_AND_REPORTS]]
- [[ACHIEVEMENTS]]
- [[LOCAL_LEAGUE_AND_RANKINGS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]

## Open Questions

- Should hydration track plain water only, or allow optional beverage types (tea/electrolytes) with transparent display?
- What informational sanity-check bounds should trigger a gentle warning when customizing daily goals?
