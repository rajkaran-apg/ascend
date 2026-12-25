---
title: Hydration User Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - hydration
  - milestone-8
---

# Hydration User Flows

## Purpose

Defines offline UX flows for hydration tracking, customizable units/goals, reminders, history, and **safe non-excessive messaging** (`S-30`–`S-32`).

## Core Flow
1. **Hydration Dashboard (`S-30`):** Progress ring (**visually capped at `100%`**) + today's numeric total & unit (`ml`, `oz`, or custom glasses) + one-tap quick-add chips (`+200`, `+250`, `+500`, `Custom`) + today's timestamped log list (tap to edit/delete with Undo).
2. **Goal Exceeded Guardrail:** When intake passes the daily target, the ring stays calmly capped at `100%` with **neutral informational messaging** (*"Daily goal reached. Listen to your thirst — extra water does not add bonus points."*). **Zero celebratory bonus badges or pressure to drink more!**
3. **Edit Entry / Goal Sheet (`S-31`):** Adjust amount/time of any logged entry (updates history & reports), configure daily target with preferred unit, show a calm non-alarming note if the user sets an unusually low or high target.
4. **Reminder Shortcut:** Direct link to Hydration section inside `S-56` (frequency, active window, quiet hours, auto-pause once target reached).
5. **History & Trends (`S-32`):** Daily/weekly/monthly bar charts (gaps clearly distinct from `0`), historical day editing, accessible summary text.

## Safety & Edge Cases
- Changing today's target preserves past days' effective targets (`effective_from_date`).
- Works identically offline; never rewards overhydration in Achievements or Local League.

## Related Documents
- [[HYDRATION]]
- [[notifications-and-settings-flows]]
- [[03-core-tracking]]
