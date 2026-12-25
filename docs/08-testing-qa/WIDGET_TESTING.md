---
title: Widget Testing
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
---

# Widget Testing

## Purpose

Defines planned UI component and screen tests under `app/mobile/test/widget/` covering responsiveness, theming, accessibility, and core interaction states.

## Priority Widget Test Scenarios

- **Theme parity:** Render key screens and dialogs in both **dark theme** and **light theme** without unreadable text or missing surface contrast.
- **Dynamic font scaling:** Verify critical screens (Home, Nutrition log, Workout session, Smart Import review, Settings) handle large system font scales without overflow or clipped buttons.
- **Screen-reader semantics:** Assert meaningful semantic labels, states, and traversal order on interactive controls, calendar day cells, and chart summaries.
- **Non-color status cues:** Verify planned vs. actual, completed vs. unlogged, rest days, and Smart Import warnings include text/icon labels alongside color.
- **All UI states:** Test empty states, populated states, processing/loading states, validation errors, and offline/permission-denied recovery messages.
- **Safe interaction flows:** Destructive confirmations (delete profile, discard import draft, replace backup), Smart Import draft edit-and-approve flow, and disabled bonus cues when hydration exceeds healthy target.
- **Reduced motion:** Confirm transitions honor reduce-motion accessibility flags.

## Optional Future Addition

- Consider golden screenshot regression tests once the design system and original visual assets stabilize.

## Related Documents

- [[TESTING_STRATEGY]]
- [[ACCESSIBILITY_REQUIREMENTS]]
- [[THEME_SYSTEM]]
- [[DESIGN_REQUIREMENTS]]

## Open Questions

- Should golden tests run in CI (noting OS font rendering differences across machines) or remain local developer checks?
