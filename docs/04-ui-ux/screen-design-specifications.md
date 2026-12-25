---
title: Complete Screen Design Specifications (S-01 to S-60)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - screens
  - milestone-9
---

# Complete Screen Design Specifications (`S-01`–`S-60`)

## Purpose

Ensures **100% of the `60` Step 8 screens** have an assigned high-fidelity visual template, Dark/Light theme binding, glass-usage decision, key state styling, and mockup-spec link — **zero omitted screens**.

## Reusable Visual Templates (`T-1`–`T-8`)

| Template | Layout Pattern | Glass Allowed? | Shared Across |
| :--- | :--- | :--- | :--- |
| **`T-1` Hero Focus** | Centered visual mark / card on `bg.base`, max-width `420 dp`, clear bottom CTA stack | Hero card only | `S-01`, `S-02`, `S-03`, `S-09`, `S-12` |
| **`T-2` Dashboard Hub** | Top bar + summary hero + action strip + stacked `surface.primary` cards (2-col tablet) | Floating nav + optional hero | `S-13`, `S-22`, `S-23`, `S-30`, `S-33`, `S-42`, `S-49`, `S-55` |
| **`T-3` List & Search** | Search bar (`52 dp`, `border.strong`) + filter chips + flat `surface.primary` rows | **No** (crisp opaque!) | `S-10`, `S-24`, `S-25`, `S-26`, `S-36`, `S-40`, `S-46`, `S-50`, `S-52` |
| **`T-4` Form / Editor** | Single readable column (`maxWidth 640 dp`), persistent labeled inputs, sticky bottom CTA | **No** (crisp opaque!) | `S-04`, `S-05`, `S-06`, `S-07`, `S-08`, `S-11`, `S-27`, `S-35`, `S-45`, `S-56`, `S-57`, `S-58`, `S-60` |
| **`T-5` Detail & Analytics** | Summary header + chart card (`fl_chart`) + `View as table` toggle + metric breakdown | **No** (crisp opaque!) | `S-29`, `S-32`, `S-34`, `S-37`, `S-41`, `S-44`, `S-54` |
| **`T-6` Focus Flow (No Nav)** | Full-screen opaque header w/ progress or timer + structured content + pinned bottom action | **No** (max legibility!) | `S-15`, `S-16`, `S-17`, `S-19`, `S-20`, `S-21`, `S-38`, `S-39` |
| **`T-7` Calendar Grid** | Month switcher + summary pill + `7×6` non-color-only tile grid + compact legend | Floating nav only | `S-47` |
| **`T-8` Modal Sheet / Dialog** | `radius.xl` top corners (sheet) / `radius.lg` (dialog), drag handle, `55%`/`42%` scrim | Optional subtle sheet glass | `S-14`, `S-18`, `S-28`, `S-31`, `S-43`, `S-48`, `S-51`, `S-53`, `S-59` |

## Complete `60`-Screen Visual Assignment Table

| Group | Screen IDs & Titles | Template | Theme Coverage | Visual Mockup Folder |
| :--- | :--- | :--- | :--- | :--- |
| **A. Onboarding** (`9`) | `S-01` Splash · `S-02` Welcome · `S-03` Intro Pager · `S-04` Privacy/Disclaimer · `S-05` Create Profile · `S-06` Customize · `S-07` Goals · `S-08` Notif Explainer · `S-09` Ready | `T-1`, `T-4` | Dark + Light | `design/ui-ux/mockups/01-onboarding/` |
| **B. Profiles** (`4`) | `S-10` Switcher · `S-11` Edit/Lock · `S-12` Unlock Gate · `S-59` Delete Confirm | `T-3`, `T-4`, `T-1`, `T-8` | Dark + Light | `design/ui-ux/mockups/02-profiles/` |
| **C. Home** (`2`) | `S-13` Home Dashboard · `S-14` Customize Sheet | `T-2`, `T-8` | Dark + Light | `design/ui-ux/mockups/03-home/` |
| **D. Smart Import** (`7`) | `S-15` Hub · `S-16` Progress · `S-17` Draft Review · `S-18` Edit Item · `S-19` Conflicts · `S-20` Schedule Preview · `S-21` Result/Error | `T-6`, `T-8` | Dark + Light | `design/ui-ux/mockups/04-smart-import/` |
| **E. Nutrition** (`8`) | `S-22` Track Hub · `S-23` Nutrition Dash · `S-24` Food Log · `S-25` Meal Plans · `S-26` Search Food · `S-27` Custom Food · `S-28` Item Confirm/Edit · `S-29` Summary | `T-2`, `T-3`, `T-4`, `T-8`, `T-5` | Dark + Light | `design/ui-ux/mockups/05-nutrition/` |
| **F. Hydration** (`3`) | `S-30` Hydration Dash · `S-31` Goal/Entry Sheet · `S-32` History/Trends | `T-2`, `T-8`, `T-5` | Dark + Light | `design/ui-ux/mockups/06-hydration/` |
| **G. Workouts** (`9`) | `S-33` Dash/Plans · `S-34` Plan Detail · `S-35` Create/Edit Plan · `S-36` Exercise Library · `S-37` Exercise Detail · `S-38` Active Session · `S-39` Finish Summary · `S-40` History/Edit · `S-41` Analytics | `T-2`, `T-5`, `T-4`, `T-3`, `T-6` | Dark + Light | `design/ui-ux/mockups/07-workouts/` |
| **H. Sleep & Recovery** (`3`) | `S-42` Sleep Dash · `S-43` Log/Edit Sheet · `S-44` History/Trends | `T-2`, `T-8`, `T-5` | Dark + Light | `design/ui-ux/mockups/08-sleep-recovery/` |
| **I. Reflection** (`2`) | `S-45` Reflection Editor · `S-46` Reflection History/Search | `T-4`, `T-3` | Dark + Light | `design/ui-ux/mockups/09-reflection/` |
| **J. Calendar** (`2`) | `S-47` Discipline Month · `S-48` Day Detail/Rest Sheet | `T-7`, `T-8` | Dark + Light | `design/ui-ux/mockups/10-discipline-calendar/` |
| **K. Achievements & League** (`4`) | `S-50` Achievements · `S-51` Detail · `S-52` Local League (`LOCAL`) · `S-53` Scoring Sheet | `T-3`, `T-8` | Dark + Light | `design/ui-ux/mockups/11-achievements-league/` |
| **L. Reports** (`2`) | `S-49` Insights Hub · `S-54` Reports Builder & Preview *(always Light-paper PDF export!)* | `T-2`, `T-5` | Dark + Light (+ PDF Light) | `design/ui-ux/mockups/12-reports/` |
| **M. Settings & Legal** (`5`) | `S-55` More Menu · `S-56` Notifications/Quiet Hours · `S-57` Settings · `S-58` Backup/Restore · `S-60` About/Disclaimers/Licenses | `T-2`, `T-4` | Dark + Light | `design/ui-ux/mockups/13-settings/` |

**Total accounted for:** `9 + 4 + 2 + 7 + 8 + 3 + 9 + 3 + 2 + 2 + 4 + 2 + 5` = **`60 / 60`** screens (`0` omitted!).

## Key Differentiating Visual Rules
- **Smart Import (`S-15`–`S-21`):** Always high-contrast opaque cards; `EXTRACTED` (neutral slate pill) vs. `SUGGESTED` (violet outline) vs. `UNKNOWN` / `NEEDS REVIEW` (amber warning icon + text).
- **Planned vs. Actual (`S-13`, `S-23`–`S-25`, `S-33`, `S-47`):** Dashed `1.5 dp` border + `PLANNED` text badge vs. solid accent fill + `ACTUAL` / check icon.
- **Rest Day (`S-13`, `S-33`, `S-47`, `S-48`):** Calm slate `status.restDay` + moon/leaf icon — never red error styling.
- **Local League (`S-52`):** Persistent `LOCAL` sky-blue info banner above list stating *"On this device only — not a global online leaderboard"*.
- **Sleep (`S-42`–`S-44`):** Persistent `Self-reported manual entry` pill — zero sleep-stage visuals.

## Related Documents
- [[navigation-and-screen-inventory]] · [[MOCKUP_INDEX]] · [[component-visual-specifications]]
