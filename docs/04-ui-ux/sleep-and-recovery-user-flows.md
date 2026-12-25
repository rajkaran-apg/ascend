---
title: Sleep and Recovery User Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - sleep
  - recovery
  - milestone-8
---

# Sleep and Recovery User Flows

## Purpose

Defines offline UX flows for honest, self-reported sleep duration and subjective recovery tracking (`S-42`–`S-44`).

## Core Rules
- **Always label data clearly as `Self-reported` (manual entry).**
- **Never imply sleep-stage measurement** (no REM / Deep / Light charts without a validated sensor data source!).
- Overnight sleep crossing midnight attributes by default to the **wake-up date** (clearly displayed on the entry sheet).

## Flow Summaries
- **Sleep Dashboard (`S-42`):** Last night's self-reported duration, bedtime → wake window, subjective sleep quality (1–5 clear labeled scale), energy level (1–5), optional note, gentle reminder link, and a subtle `Self-reported manual entry` info pill.
- **Log / Edit Sleep & Recovery Sheet (`S-43`):** Pick bedtime + wake time (auto-calculates duration) **or** enter total duration directly; optional subjective quality, energy, soreness, and recovery notes; edit/delete past entries updating trends & calendar.
- **Sleep History & Trends (`S-44`):** Weekly/monthly duration bar chart (missing nights shown as empty gaps, never `0 hrs`!), subjective quality/energy trends, non-medical informational copy reminding users to seek qualified guidance for persistent sleep issues.

## Empty & Edge States
- **Empty state:** Warm calm prompt (*"Log your first morning check-in — takes 10 seconds."*) — never warns of poor health.
- **Unusually short/long entry (e.g., `24 min` or `18 hr`):** Gentle confirm check (*"Is this duration correct?"*) to catch AM/PM typos!

## Related Documents
- [[SLEEP_AND_RECOVERY]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]
- [[04-recovery-reflection-calendar]]
