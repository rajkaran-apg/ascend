---
title: Discipline Calendar
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Discipline Calendar

## Purpose

Defines requirements for the visual calendar that brings together daily nutrition, hydration, workouts, sleep/recovery, reflections, and planned rest days.

## Confirmed Requirements

- **Rest days are NOT failures:** Planned rest or recovery days must be visually honored as valid discipline states and must **never** break a healthy streak or count as a failed day.
- **Accessible indicators:** Use icons, patterns, labels, or shapes alongside color — never color alone.
- **Accurate sync with historical edits:** Editing a past meal, hydration log, workout, sleep entry, or reflection immediately updates that day's calendar status.
- **Offline:** Computed and displayed entirely from local records.

## Proposed Capabilities

- Month view and compact week strip on Home.
- Tap any day to inspect or edit a concise breakdown across pillars (planned vs. actual workout, nutrition, hydration, sleep/recovery, reflection indicator).
- Toggle/schedule **Planned Rest Day** or **Recovery Day** directly from a date.
- Distinct visual states (labels proposed):
  - *Complete / Balanced*
  - *Partial Progress*
  - *Planned Rest / Recovery*
  - *Unlogged / Neutral* (calm neutral state, not harsh red failure alarms)
- Transparent streak rules explained via an info modal (e.g., showing how planned rest days preserve consistency).

## Related Documents

- [[ACHIEVEMENTS]]
- [[LOCAL_LEAGUE_AND_RANKINGS]]
- [[WORKOUTS]]
- [[SLEEP_AND_RECOVERY]]
- [[ACCESSIBILITY_REQUIREMENTS]]

## Open Questions

- How many consecutive rest/recovery days should preserve a streak before prompting a gentle check-in without shaming?
- Can a user mark a past date retroactively as a *sick/recovery day*?
