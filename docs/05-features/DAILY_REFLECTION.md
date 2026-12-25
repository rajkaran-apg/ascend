---
title: Daily Reflection
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Daily Reflection

## Purpose

Defines requirements for ASCEND's private, offline daily reflection journal supporting self-awareness, mindset, and sustainable personal development.

## Confirmed Requirements

- **Private on-device storage:** Entries remain strictly local inside the encrypted database, isolated to the active profile.
- **Never exposed publicly or in rankings:** Reflection text, mood tags, and personal notes are strictly excluded from Local League views and shared summaries.
- **Optional & low-friction:** Journaling supports consistency without punitive guilt if a user skips a day.
- **Editable history:** Users can view, edit, or delete past reflections.

## Proposed Capabilities

- Lightweight structured prompts (e.g., *What went well today?*, *One thing to improve tomorrow?*, *Energy/focus note*) plus freeform text.
- Simple optional mood/mindset tag (strictly private, non-clinical).
- Local evening reflection reminder (customizable/disableable).
- Local keyword search and calendar jump-to-date.
- Optional inclusion toggle when exporting personal reports (default **excluded** from shared/summary PDF exports so users don't accidentally share private journal text!).

## Safety & Privacy Guardrails

- Never log reflection content in diagnostic logs.
- Clearly note that ASCEND is a personal reflection tool, not therapy, counseling, or crisis support.

## Related Documents

- [[PROFILE_DATA_ISOLATION]]
- [[DISCIPLINE_CALENDAR]]
- [[NOTIFICATIONS]]
- [[ANALYTICS_AND_REPORTS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]

## Open Questions

- Should reflection entries require an optional extra unlock prompt even inside an unlocked profile?
- Should reflection prompts rotate gently or stay fixed/user-customizable in v1.0?
