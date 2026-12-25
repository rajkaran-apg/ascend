---
title: Sleep and Recovery
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Sleep and Recovery

## Purpose

Defines requirements for tracking sleep duration and subjective recovery honestly, without making unvalidated medical or sensor-based claims.

## Confirmed Requirements

- **Track sleep duration:** Users can manually record bedtime/wake time or total sleep duration offline, and edit past entries.
- **Track subjective recovery:** Users can log how rested/recovered they feel (e.g., self-reported energy, soreness, readiness notes).
- **No false sleep-stage claims:** Do **not** claim to measure REM, deep, or light sleep stages without validated sensor data and appropriate review.
- **Rest days supported:** Recovery context integrates with the Discipline Calendar and recommendations so resting is treated as smart training, not failure.

## Proposed Capabilities

- Simple morning check-in card (sleep duration + subjective recovery scale + optional note).
- Customizable target sleep window and optional wind-down/bedtime local reminder.
- Gentle trend views (daily/weekly/monthly sleep duration & subjective recovery).
- Transparent rules-based context (e.g., *"You logged lower sleep and low recovery today — consider lighter effort or a planned rest day"*), clearly labeled as informational guidance, not medical advice.

## Health & Safety Guardrails

- Clearly label all recovery scores/notes as self-reported/informational — never diagnostic.
- Do not claim to detect sleep apnea, insomnia, or other medical conditions.

## Related Documents

- [[WORKOUTS]]
- [[DISCIPLINE_CALENDAR]]
- [[ANALYTICS_AND_REPORTS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]

## Open Questions

- Should future versions consider optional read-only integration with OS health platforms (Health Connect / Apple Health), or stay strictly manual-entry in v1.0?
- How should overnight sleep crossing midnight be attributed to a calendar date (e.g., wake-up date by default)?
