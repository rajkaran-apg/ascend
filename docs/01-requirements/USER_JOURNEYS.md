---
title: User Journeys
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - requirements
---

# User Journeys

## Purpose

Describes the primary end-to-end user journeys ASCEND must support cleanly, offline, and with clear recovery paths.

## Journey Overview

```mermaid
flowchart LR
    A["First Launch / Onboarding"] --> B["Create Local Profile"]
    B --> C["Set Goals or Smart Import Plan"]
    C --> D["Daily Loop: Plan, Log, Hydrate, Train, Recover, Reflect"]
    D --> E["Discipline Calendar & Achievements"]
    D --> F["Analytics, Reports & Export"]
    D --> G["Encrypted Local Backup"]
```

## Core Journeys

### J1 — First Launch & Local Profile Setup
1. User opens ASCEND offline.
2. Reads brief privacy promise (*stays on device, no account required*) and health disclaimer acknowledgment.
3. Creates a local profile (alias, preferences, goals, optional character companion).
4. Optionally enables local reminders and dark/light theme.
5. Lands on the Home dashboard ready to log.

### J2 — Daily Nutrition Planning vs. Consumption
1. User views planned meals for the day.
2. Logs actual consumed meals (from plan, edited quantity, or new entry).
3. Planned and actual totals remain distinct.
4. Later edits a previous day's quantity; historical daily/weekly/monthly reports recalculate consistently.

### J3 — Hydration Check-In
1. User sets a reasonable daily hydration goal and reminder window.
2. Receives a local reminder (respecting quiet hours).
3. Logs water quickly (in-app or via proposed widget).
4. System stops encouraging extra intake once the healthy target range is reached.

### J4 — Workout Session & Historical Edit
1. User starts a planned or ad-hoc workout offline.
2. Logs exercises, sets, reps, weights, durations, rest intervals, and notes.
3. Finishes session; sees transparent local rules-based insights (e.g., progression notes) without unverified medical claims.
4. Edits a past session to fix a mistyped weight; reports and discipline records update accurately.

### J5 — Sleep, Recovery & Planned Rest Day
1. User logs sleep duration and subjective recovery.
2. Marks or follows a planned rest day.
3. Discipline calendar displays the rest day neutrally/positively — not as a missed streak or failure.

### J6 — Daily Reflection
1. User opens the private reflection view (in-app or after an optional reminder).
2. Writes brief daily notes or structured prompts.
3. Entry is saved locally, isolated to their profile, and excluded from local league display.

### J7 — Smart Plan Import (Offline Review Workflow)
1. User picks a local plan file (e.g., PDF, DOCX, TXT, CSV, XLSX, JPG, PNG — per supported phase).
2. App parses the file entirely on-device (no upload).
3. Parsed workouts/meals appear in an **editable draft** view with uncertain or conflicting items highlighted.
4. User resolves warnings, edits or discards items, and explicitly approves saving into their active profile.

### J8 — Local Multi-Profile Switching & Ranking
1. User switches profiles on a shared device (passing optional PIN/biometric lock if enabled).
2. Views transparent local league standings calculated deterministically from opted-in profiles.
3. Inspects the scoring breakdown and tie-breaker explanation.

### J9 — Report Generation, Backup & Restore
1. User selects date range (daily/weekly/monthly) and report type (nutrition, hydration, workout, sleep, or combined).
2. Exports local PDF or CSV; optionally shares via OS native share sheet.
3. Creates an encrypted local backup; later restores it with integrity verification before overwriting/merging.

## Related Documents

- [[FUNCTIONAL_REQUIREMENTS]]
- [[FEATURE_REQUIREMENTS]]
- [[OFFLINE_TESTING]]
- [[INTEGRATION_TESTING]]

## Open Questions

- Should Smart Import drafts persist across app restarts if the user pauses midway through reviewing a long plan?
- During backup restore on a device with existing profiles, should the default UX be *add/merge safely* or *replace after explicit confirmation*?
