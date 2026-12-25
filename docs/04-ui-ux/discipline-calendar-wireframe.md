---
title: Discipline Calendar Wireframe
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - calendar
  - milestone-8
---

# Discipline Calendar Wireframe (`S-47` & `S-48`)

## Purpose

Defines the visual monthly calendar and day-detail sheet connecting all daily pillars while honoring **planned rest days** as valid discipline.

## Visual State Legend (Color + Icon/Pattern — Never Color Alone!)

| Day State | Color Token | Non-Color Cue | Meaning |
| :--- | :--- | :--- | :--- |
| **Complete / Balanced** | `status.success` | Solid check dot | Active pillars met balanced target |
| **Partial Progress** | `accent.primary` | Half-filled arc / partial dots | Some daily pillars logged |
| **Planned Rest / Recovery** | `status.restDay` | Calm moon/leaf icon + outline | Intentional rest — **preserves consistency, never a failure!** |
| **Planned (Future)** | `status.planned` | Dashed border | Scheduled workout/meal ahead |
| **Unlogged / Neutral** | `text.muted` | Empty neutral cell | No entry recorded (zero harsh red alarm!) |
| **Achievement Earned** | `accent.secondary` | Tiny star/diamond corner marker | Milestone unlocked on this date |

## Screens
- **Monthly Calendar (`S-47`):** Month selector (`< Dec 2026 >`), compact non-punitive consistency summary (*"14 balanced · 4 rest days"* — accompanied by an accessible *How streaks work* info sheet!), `7×6` accessible day grid (≥ `44–48 dp` cells), compact horizontal legend below.
- **Day Detail & Rest-Day Toggle Sheet (`S-48`):** Shows that date's snapshot across **Workout**, **Nutrition** (planned vs. actual), **Hydration**, **Sleep & Recovery**, **Reflection** (shows *Saved* / *Not written* — tap to open private editor), and **Achievements** earned; includes 1-tap **Mark as Planned Rest Day** toggle (allowed on today, future, or recovery retroactive edit) and jump links to edit any historical log!

## Low-Fidelity Wireframe
See `design/ui-ux/wireframes/04-recovery-reflection-calendar.md` (`S-47`, `S-48`).

## Related Documents
- [[DISCIPLINE_CALENDAR]]
- [[accessibility-guidelines]]
- [[04-recovery-reflection-calendar]]
