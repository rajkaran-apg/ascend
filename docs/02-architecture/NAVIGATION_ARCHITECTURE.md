---
title: Navigation Architecture
project: ASCEND
status: Implemented (Step 14)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Navigation Architecture

## Purpose

Defines ASCEND's proposed declarative routing structure using **GoRouter** (`go_router` — Proposed, `ADR-003`), including route protection, nested navigation, deep links, back behavior, and strict privacy rules.

## Top-Level Route Map (Proposed)

```text
/onboarding                  # First launch: privacy promise & disclaimer ack
/profiles                    # Local profile selector & create profile
/profiles/unlock/:profileId  # Optional PIN / biometric gate (opaque ID only)

# StatefulShellRoute (Main authenticated/active-profile shell — 5 tabs proposed)
/home                        # Home dashboard (quick logs, today summary)
/track                       # Nutrition, Hydration, Workouts, Sleep quick hub
  /track/nutrition           # Meal plan vs. actual log
  /track/hydration           # Water log & target editor
  /track/workouts            # Plans, history & start session
  /track/workouts/session/:sessionId   # Active workout mode (full-screen, root navigator)
  /track/sleep               # Sleep duration & recovery log
  /track/reflection          # Private daily reflection journal
/calendar                    # Discipline calendar & planned rest days
/insights                    # Analytics, reports, achievements & Local League
  /insights/reports          # Daily/weekly/monthly pillar + combined PDF/CSV
  /insights/achievements     # Milestones
  /insights/league           # Local League (clearly labeled LOCAL)
/more                        # Settings, Smart Import, Backup/Restore, Profiles
  /more/smart-import         # File picker → draft review → approval
  /more/settings             # Theme, units, notifications, privacy/lock, character mode, legal
  /more/backup               # Encrypted local backup & restore
  /more/widgets              # Widget configuration & preview mask
```

- **Active Step 14 Status:** Implemented in `app/mobile/lib/app/routing/app_router.dart` using `go_router 18.2.1` (`StatefulShellRoute.indexedStack`, 5 tabs + all 12 placeholder destinations + `/startup`, `/startup-error`, `/onboarding`, and `/profiles/:id/delete`). See [[STEP_14_APP_INTEGRATION]].

## Route Guards & Redirect Rules

1. **No onboarding completed OR zero profiles exist** → redirect to `/onboarding`.
2. **Active profile unset** (e.g., multi-profile chooser on launch or after deleting active profile) → redirect to `/profiles`.
3. **Target profile has lock enabled and is not unlocked in memory** → redirect to `/profiles/unlock/:profileId`.
4. **App backgrounded beyond lock timeout** (if enabled) → lock active profile and route through unlock guard on resume.

## Privacy & Logging Rules

- **Zero sensitive data in route paths, query params, or `extra` logs:** Pass only opaque UUID/ULID identifiers (`:sessionId`, `:jobId`, `:profileId`) or simple period keys (`2026-12-25`). **Never** put display names, reflection text, meal descriptions, weights, or PINs inside URIs.
- Disable verbose GoRouter debug logging (`debugLogDiagnostics: false`) in release builds.

## Deep Links, Modals & Back Behavior

- **Notification & widget deep links:** Resolve target route only after verifying active profile & unlock guard (if the widget's profile is locked, show unlock screen first, then proceed to target route).
- **Root-navigator full-screen flows:** Active workout session, Smart Import review draft, and report preview use the root navigator (hiding bottom tabs) to prevent accidental tab switching mid-flow.
- **Unsaved/active-flow confirmation:** Intercept back navigation on unsaved Smart Import edits or dirty reflection editors with a calm *Save Draft / Discard / Keep Editing* prompt. Active workouts auto-save sets so back navigation pauses safely without losing progress.
- **Android predictive back & iOS swipe-back:** Preserve standard platform back gestures wherever safe.

## Related Documents

- [[APPLICATION_ARCHITECTURE]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
- [[DESIGN_REQUIREMENTS]]
- [[HOME_SCREEN_WIDGETS]]
- [[NOTIFICATIONS]]
