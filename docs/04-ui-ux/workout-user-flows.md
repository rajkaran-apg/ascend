---
title: Workout User Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - workouts
  - milestone-8
---

# Workout User Flows

## Purpose

Defines offline UX flows for workout planning, exercise library, active session logging with rest timers, accidental-exit recovery, historical edits, and transparent analytics (`S-33`–`S-41`).

## Active Session & Crash-Recovery Flow

```mermaid
flowchart LR
    Start["Start Plan or Quick Workout"] --> Active["S-38 Active Session\n(Full-Screen · Auto-Saves Every Set)"]
    Active --> Timer["Integrated Rest Timer\n(Pause / Skip / +15s)"]
    Active -. App Killed / Back Pressed .-> Draft["Persisted In-Progress Session"]
    Draft -. Relaunch / Home Banner .-> Active
    Active -- Finish --> Fin["S-39 Summary & Notes\n(Non-Medical Progression Note)"]
    Active -- Discard --> Confirm["Confirm Discard Session"]
```

## Flow Summaries
- **Workout Dashboard & Plans (`S-33`):** Shows today's planned workout, **Planned Rest Day** option, saved plans, quick *Empty Workout* start, and *Import workout plan* (`S-15`).
- **Plan Detail (`S-34`) & Create/Edit Plan (`S-35`):** Structured exercise list with planned sets/reps/rest/notes; reorderable with accessible Move Up/Down controls; separate from actual history.
- **Exercise Library (`S-36`) & Detail (`S-37`):** Offline searchable catalog (weighted, bodyweight, timed, cardio) + custom exercise creation; plain cues & notes.
- **Active Workout Session (`S-38`):** Full-screen (hides bottom nav), tabular numbers (`tabularFigures()`), previous-session reference shown subtly inline, add/swap exercise on the fly, log sets/reps/weight/duration/rest/notes, integrated non-blocking rest timer, **auto-saves every set immediately** so accidental back/OS kills never lose progress.
- **Finish Workout (`S-39`):** Clean recap (duration, exercises, sets completed, optional session note) + transparent, non-medical rules-based note if applicable (*"Based on recent logs — adjust for how you feel today."*).
- **Workout History & Historical Edit (`S-40`):** Browse past sessions by date/plan; edit any past set/weight/duration/note — triggers report, calendar, achievement & Local League recalculation.
- **Workout Analytics (`S-41`):** Session consistency, exercise progression line charts (gaps for unlogged weeks), accessible text summary, rest days displayed respectfully.

## Related Documents
- [[WORKOUTS]]
- [[03-core-tracking]]
- [[discipline-calendar-wireframe]]
