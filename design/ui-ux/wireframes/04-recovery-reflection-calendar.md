---
title: Wireframes — Recovery, Reflection & Calendar (S-42 to S-48)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - wireframe
  - milestone-8
---

# Low-Fidelity Wireframes: Sleep & Recovery, Reflection & Calendar (`S-42`–`S-48`)

---

## S-42 — Sleep & Recovery Dashboard
- **Purpose:** Honest manual sleep duration & subjective recovery check-in (**no false sleep-stage claims**).
- **Entry points:** `S-22`, Home expandable section (`S-13`).
- **Main content:** Pill: `Self-reported manual entry`, last night's duration (`7h 20m`), bedtime → wake window, subjective quality (`Good`, 4/5), energy level (`Steady`, 4/5), optional note, `Log / Edit sleep` button, `Trends` link, `Reminder` link.
- **Primary action:** `Log sleep & recovery` → `S-43`.
- **Secondary actions:** `History & trends` → `S-44`, `Reminders` → `S-56`.
- **Navigation behavior:** Standard stack.
- **Important states:** Empty morning prompt, Logged today.
- **Validation & error behavior:** Never shows REM/Deep/Light stages!
- **Accessibility:** Number + word labels (`4 of 5 — Good`).

## S-43 — Log / Edit Sleep & Recovery Sheet
- **Purpose:** Fast bedtime/wake entry or direct duration input + subjective recovery note.
- **Entry points:** `S-42`, `S-13` quick action, Calendar (`S-48`).
- **Main content:** Wake-date label (explains overnight midnight attribution), toggle (`Bedtime & Wake` | `Total duration`), labeled 1–5 subjective Quality, Energy, and optional Soreness selectors, optional note.
- **Primary action:** `Save check-in`.
- **Secondary actions:** `Delete entry` (edit mode), `Cancel`.
- **Navigation behavior:** Sheet returns & updates trends/calendar.
- **Important states:** New, Edit, Unusual duration confirm (`< 1h` or `> 16h` catches AM/PM mistakes!).
- **Validation & error behavior:** Positive duration required; notes optional.
- **Accessibility:** Accessible pickers and labeled scale buttons.

## S-44 — Sleep History & Trends
- **Purpose:** Weekly/monthly duration & subjective recovery trends with missing-night gaps.
- **Entry points:** `S-42`, `S-54`.
- **Main content:** Period toggle (`Week` / `Month`), duration bar chart (unlogged nights left blank — never `0h`!), average across logged nights only, subjective trend line, non-medical footnote.
- **Primary action:** Tap night bar → edit (`S-43`).
- **Secondary actions:** `Export report` → `S-54`.
- **Navigation behavior:** Standard stack.
- **Important states:** Empty, Partial, Populated.
- **Validation & error behavior:** Honest denominator (`N of M nights logged`).
- **Accessibility:** Text summary + tabular view.

## S-45 — Daily Reflection Editor (New / Edit)
- **Purpose:** Calm, distraction-free private journal scoped strictly to the active profile.
- **Entry points:** `S-22`, Home (`S-13`), Calendar (`S-48`), Reminder deep link.
- **Main content:** Pill: `Private — stays in this profile only`, date selector, three optional prompt cards (*1. What did I accomplish today?*, *2. What could I improve?*, *3. What is tomorrow's priority?*), optional freeform note, optional simple non-clinical mood tag.
- **Primary action:** `Save reflection`.
- **Secondary actions:** `History & search` → `S-46`, `Delete` (edit mode).
- **Navigation behavior:** Clean opaque writing surface (no glass blur!). Dirty-form back confirmation (*Save / Discard / Keep writing*).
- **Important states:** Empty prompts, Draft edited, Saved.
- **Validation & error behavior:** Save allowed with even a single prompt filled.
- **Accessibility:** Keyboard-safe scrolling, generous line height (`1.5`), zero guilt for skipping days.

## S-46 — Reflection History & Search
- **Purpose:** Browse and search private past reflections offline.
- **Entry points:** `S-45`.
- **Main content:** Local search bar (matches prompts/notes), chronological card list (date, mood tag, short preview), tap card → `S-45`.
- **Primary action:** Tap entry to view/edit (`S-45`).
- **Secondary actions:** `+ New reflection`.
- **Navigation behavior:** Stays strictly inside active profile's private scope.
- **Important states:** Empty, Search results, No matches.
- **Validation & error behavior:** Offline instant filtering; zero text exposed in logs.
- **Accessibility:** Clear date headings & semantic labels.

## S-47 — Discipline Calendar (Monthly View)
- **Purpose:** Visual monthly consistency overview celebrating **both** active habits and planned rest days.
- **Entry points:** Tab 3 (`Calendar`).
- **Main content:**
  ```text
  +--------------------------------+
  | <  December 2026  >     [Info] |
  | 14 Balanced · 4 Rest Days      |
  | Mo Tu We Th Fr Sa Su           |
  |     1  2  3  4  5  6           |
  |  ✓  ✓  ◐  ☾  ✓  -  ·  ...      |
  | Legend: ✓ Balanced  ◐ Partial  |
  |  ☾ Rest Day  [ ] Planned  - Un |
  +--------------------------------+
  | Tap any date to view or edit   |
  +--------------------------------+
  ```
- **Primary action:** Tap any day cell → `S-48`.
- **Secondary actions:** `< / >` month navigation, `Info` (*How streaks & rest days work* sheet).
- **Navigation behavior:** Persistent 5-tab shell.
- **Important states:** Current month, Past month, Future planned month, Empty.
- **Validation & error behavior:** Never displays harsh red "FAILED" cells for rest or unlogged days!
- **Accessibility:** Every day cell ≥ `44–48 dp`, distinct icons/patterns + full TalkBack readout (*"December 4, planned rest day, streak preserved"*).

## S-48 — Calendar Day Detail & Rest-Day Toggle Sheet
- **Purpose:** Inspect/edit every pillar for a chosen date and toggle planned rest status.
- **Entry points:** Tap day in `S-47`.
- **Main content:** Date header, `Planned Rest / Recovery Day` toggle switch (with calm explainer), compact rows (`Workout`, `Nutrition: Planned vs Consumed`, `Hydration`, `Sleep & Recovery`, `Reflection: Saved/Not written`, `Achievements earned`), each row opens its respective editor.
- **Primary action:** Close / jump to edit any pillar.
- **Secondary actions:** Toggle Rest Day (recalculates calendar/league immediately).
- **Navigation behavior:** Bottom sheet returning to `S-47`.
- **Important states:** Today, Past day (editable!), Future planned day, Rest day active.
- **Validation & error behavior:** Retroactive rest day allowed cleanly; updates derived summaries atomically.
- **Accessibility:** Clear toggle state announcement; zero private reflection text previewed in sheet (tap to open private `S-45`).
