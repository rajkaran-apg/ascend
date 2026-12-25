---
title: Wireframes — Core Tracking (S-22 to S-41)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - wireframe
  - milestone-8
---

# Low-Fidelity Wireframes: Track Hub, Nutrition, Hydration & Workouts (`S-22`–`S-41`)

---

## S-22 — Track Pillar Hub
- **Purpose:** Clean launchpad to all 5 daily tracking pillars + Smart Plan Import.
- **Entry points:** Tab 2 (`Track`).
- **Main content:** 5 large status cards (`Nutrition`, `Hydration`, `Workouts`, `Sleep & Recovery`, `Daily Reflection`) showing one-line today status + secondary `Import Plan File (ON-DEVICE)` card.
- **Primary action:** Tap any pillar card.
- **Secondary actions:** `Import plan file` → `S-15`.
- **Navigation behavior:** Persistent 5-tab shell.
- **Important states:** Empty day, Partial, Balanced.
- **Validation & error behavior:** N/A (read-only hub).
- **Accessibility:** Clear role labels & live today summaries.

## S-23 — Nutrition Dashboard (Planned vs. Actual)
- **Purpose:** At-a-glance nutrition totals keeping **planned** and **actual** strictly separate.
- **Entry points:** `S-22`, Home Nutrition card (`S-13`).
- **Main content:** Date strip (`< Today >`), Tabs (`Today` | `Plans` | `Summaries`), compact totals (`Consumed` solid bars vs `Planned` dashed marker, `—` if unknown!), disclaimer caption *"Estimated values — not medical precision"*, meal slot cards (`Breakfast`, `Lunch`, `Dinner`, `Snacks`) with **Confirm eaten** action on planned items.
- **Primary action:** `+ Log food` → `S-26`.
- **Secondary actions:** `Import meal plan` → `S-15`; tap planned item → `S-28`.
- **Navigation behavior:** Tabs switch between `S-24` / `S-25` / `S-29`.
- **Important states:** Empty, Planned only (0 consumed!), Partial macros (`UNKNOWN` tag), Balanced.
- **Validation & error behavior:** Never auto-logs planned meals as eaten!
- **Accessibility:** Dashed vs. solid + text badges (`PLANNED` / `CONSUMED`).

## S-24 — Daily Food Log & History
- **Purpose:** Inspect and edit today's or any past date's actual intake.
- **Entry points:** `S-23` date strip, Calendar day detail (`S-48`).
- **Main content:** Calendar date jumper, grouped meal slots showing `Planned` vs `Consumed` items, tap row to edit (`S-28`), swipe/action delete with Undo snackbar.
- **Primary action:** `+ Add food` → `S-26`.
- **Secondary actions:** Copy yesterday's logged meal (confirms quantities before saving!).
- **Navigation behavior:** Historical edit recalculates totals & reports immediately.
- **Important states:** Empty past day, Editing past record.
- **Validation & error behavior:** Confirmation / Undo on delete.
- **Accessibility:** Non-swipe delete button inside `S-28` for motor/screen-reader accessibility.

## S-25 — Meal Plan List & Builder
- **Purpose:** Create and maintain reusable meal templates without changing history.
- **Entry points:** `S-23` (`Plans` tab).
- **Main content:** Saved meal plans list (`Cutting Template`, `Weekday Balanced`, etc.), create/edit template editor, `+ Import plan` button.
- **Primary action:** `+ New meal plan`.
- **Secondary actions:** `Import plan` → `S-15`; duplicate/delete template.
- **Navigation behavior:** Editing a plan updates future suggestions only — never rewrites logged history.
- **Important states:** Empty (suggests manual create OR Smart Import).
- **Validation & error behavior:** Warn before deleting a template.
- **Accessibility:** Clear list grouping & labels.

## S-26 — Add / Search Local Food
- **Purpose:** Fast offline food lookup across bundled seed + user custom foods.
- **Entry points:** `+ Log food` from `S-23`/`S-24`/`S-25`.
- **Main content:** Search input, filter chips (`All`, `Recent`, `Custom`, `Seed`), results showing name, serving, kcal/protein (or `—` if unknown).
- **Primary action:** Tap food → `S-28`.
- **Secondary actions:** `+ Create custom food` → `S-27`.
- **Navigation behavior:** Push/sheet; preserves search query on back.
- **Important states:** Initial recents, Results, No results (prominent `Create custom food` CTA).
- **Validation & error behavior:** Offline works identically (zero network search).
- **Accessibility:** Clear-search icon button (`48 dp`).

## S-27 — Create / Edit Custom Food
- **Purpose:** Add or update personal food entries cleanly without forcing unknown macro guesses.
- **Entry points:** `S-26`, custom food menu.
- **Main content:** Required (`Name`, `Serving label`, `Base grams/ml`), Optional nullable fields (`Calories`, `Protein g`, `Carbs g`, `Fat g`, `Fiber g`), inline note when editing: *"Updates future logs only; past logs preserve original values."*
- **Primary action:** `Save food`.
- **Secondary actions:** `Cancel`, `Delete custom food`.
- **Navigation behavior:** Returns to `S-26` / `S-28` selecting newly created food.
- **Important states:** New, Edit, Partial nutrition (valid!).
- **Validation & error behavior:** Reject negative numbers; blank optional macros save as `NULL` (not `0`!).
- **Accessibility:** Numeric keyboards, clear units inside suffixes.

## S-28 — Meal Item Details / Confirm / Edit Sheet
- **Purpose:** Confirm planned → actual consumption, adjust quantity, swap food, or delete.
- **Entry points:** Tap meal item in `S-23`/`S-24`/`S-26`.
- **Main content:** Food name, `Planned` vs `Consumed` banner, serving picker + quantity stepper/input, meal slot selector, calculated totals (marking `—` for unknown nutrients), optional note.
- **Primary action:** `Mark as eaten` / `Save entry`.
- **Secondary actions:** `Remove item` (with Undo), `Edit custom food` → `S-27`.
- **Navigation behavior:** Bottom sheet returning to log.
- **Important states:** Confirming planned item, Editing historical item.
- **Validation & error behavior:** Quantity `> 0`; zero accidental silent log.
- **Accessibility:** Clear announced totals & units.

## S-29 — Nutrition Weekly / Monthly Summary
- **Purpose:** Honest aggregated nutrition trends (`N of M days logged`).
- **Entry points:** `S-23` (`Summaries` tab), `S-54`.
- **Main content:** Week/Month switcher, average calories & macros (with missing-day disclaimer), `Planned vs. Actual` comparison bars, completeness badge, link to `Export PDF/CSV` (`S-54`).
- **Primary action:** `Export report` → `S-54`.
- **Secondary actions:** Switch period.
- **Navigation behavior:** Links to `S-24` on tapping a day bar.
- **Important states:** Insufficient data (< 2 days), Partial macros, Populated.
- **Validation & error behavior:** Missing days excluded from average denominator.
- **Accessibility:** Data-table toggle below chart.

## S-30 — Hydration Dashboard
- **Purpose:** One-tap water logging with safe **capped** daily goal display.
- **Entry points:** `S-22`, Home Hydration card (`S-13`).
- **Main content:**
  ```text
  +--------------------------------+
  | < Hydration          [Goal/Cfg]|
  |        (   1,500 ml   )        |
  |        (  of 2,500 ml )        |  <- Ring capped visually at 100%!
  |  [+200] [+250] [+500] [Custom] |
  |  (Goal met note — neutral only)|
  |  Today's Log:                  |
  |  • 09:15  250 ml       [Edit]  |
  |  • 12:30  500 ml       [Edit]  |
  |  [Trends]          [Reminders] |
  +--------------------------------+
  ```
- **Primary action:** Quick-add chip (`+200`/`+250`/`+500`/`Custom`).
- **Secondary actions:** `Edit` entry / `Goal` → `S-31`; `Trends` → `S-32`; `Reminders` → `S-56`.
- **Navigation behavior:** Normal tab/stack.
- **Important states:** Empty, In progress, Goal reached/exceeded (**neutral message — zero bonus reward!**).
- **Validation & error behavior:** Undo snackbar on quick-add/delete.
- **Accessibility:** Announces exact total/target & unit; `48 dp+` chips.

## S-31 — Hydration Goal & Entry Edit Sheet
- **Purpose:** Adjust past/today water entries or customize daily goal & unit (`ml`/`oz`/`glasses`).
- **Entry points:** `Goal` or `Edit` from `S-30`.
- **Main content:** Entry mode (amount, timestamp, delete) OR Goal mode (target value, unit switcher, gentle informational caution for unusually low/high goal).
- **Primary action:** `Save`.
- **Secondary actions:** `Delete entry`, `Cancel`.
- **Navigation behavior:** Sheet returns to `S-30`.
- **Important states:** Edit entry, Edit goal, Extreme-goal notice.
- **Validation & error behavior:** Amount `> 0`; goal change applies from today forward (effective-dated!).
- **Accessibility:** Clear unit suffixes.

## S-32 — Hydration History & Trends
- **Purpose:** Weekly/monthly water consistency bars with missing-day gaps.
- **Entry points:** `S-30` (`Trends`), `S-54`.
- **Main content:** Period toggle (`Week` / `Month`), bar chart capped visually at target indicator (never praising excess spikes!), historical log list.
- **Primary action:** Tap day bar → edit day entries (`S-30`/`S-31`).
- **Secondary actions:** `Export report` → `S-54`.
- **Navigation behavior:** Standard stack.
- **Important states:** Empty, Partial, Populated.
- **Validation & error behavior:** Missing days clearly distinct from `0`.
- **Accessibility:** Text summary + tabular view.

## S-33 — Workout Dashboard & Plan List
- **Purpose:** Show today's workout (or rest day), saved plans, and quick start.
- **Entry points:** `S-22`, Home Workout card (`S-13`).
- **Main content:** Today's card (`Start planned workout` OR `Mark as Rest Day`), `Empty workout` button, `Saved plans` list, `Exercise library` (`S-36`), `History` (`S-40`), `Analytics` (`S-41`), `Import workout plan` (`S-15`).
- **Primary action:** `Start workout` → `S-38`.
- **Secondary actions:** `+ New plan` → `S-35`, `Import plan` → `S-15`, `Rest Day` toggle.
- **Navigation behavior:** Active session opens full-screen (`S-38`).
- **Important states:** No plans yet, Planned workout day, Rest day, Active session resume banner.
- **Validation & error behavior:** N/A.
- **Accessibility:** Clear `PLANNED` vs `REST DAY` cues.

## S-34 — Workout Plan Detail
- **Purpose:** Preview a reusable plan before starting or editing.
- **Entry points:** Tap plan in `S-33`.
- **Main content:** Plan title/focus/notes, ordered exercises (planned sets × reps / duration / rest), `Start this workout`, `Edit plan`, `Duplicate / Delete`.
- **Primary action:** `Start workout` → `S-38`.
- **Secondary actions:** `Edit` → `S-35`.
- **Navigation behavior:** Push `S-35` or full-screen `S-38`.
- **Important states:** Normal, Empty plan.
- **Validation & error behavior:** Confirm delete (never deletes past completed sessions!).
- **Accessibility:** Ordered exercise readouts.

## S-35 — Create / Edit Workout Plan
- **Purpose:** Build or customize workout templates separately from history.
- **Entry points:** `+ New plan` (`S-33`), `Edit` (`S-34`).
- **Main content:** Plan name, optional target day/notes, exercise list with planned sets/reps/rest + accessible Up/Down reorder, `+ Add exercise` → `S-36`.
- **Primary action:** `Save plan`.
- **Secondary actions:** `Cancel` (dirty-form confirm).
- **Navigation behavior:** Returns to `S-34`.
- **Important states:** Create, Edit, Empty exercise list.
- **Validation & error behavior:** Require plan name; positive numeric targets.
- **Accessibility:** Explicit Up/Down reorder buttons alongside drag handles.

## S-36 — Exercise Library
- **Purpose:** Searchable offline catalog + custom exercise creation.
- **Entry points:** `S-33`, `S-35`, `+ Add exercise` in `S-38`.
- **Main content:** Search input, category/equipment chips, exercise rows (`Seed` / `Custom`), `+ Create custom exercise` sheet/action.
- **Primary action:** Tap exercise → add/select (from builder/session) or open `S-37`.
- **Secondary actions:** Filter chips, Create custom.
- **Navigation behavior:** Works identically offline.
- **Important states:** Filtered, No results, Custom created.
- **Validation & error behavior:** Custom exercise requires name + type (`weighted`/`bodyweight`/`timed`/`cardio`).
- **Accessibility:** Clear type badge + search clear button.

## S-37 — Exercise Detail
- **Purpose:** View plain-language cues, tracking type, and user's own past history for an exercise.
- **Entry points:** Tap info / row in `S-36`.
- **Main content:** Exercise name, movement type, short cues (non-medical), personal history mini-chart/list, edit/delete if custom.
- **Primary action:** `Add to plan / session` (when contextual).
- **Secondary actions:** Edit custom exercise.
- **Navigation behavior:** Back cleanly.
- **Important states:** No history yet, History populated.
- **Validation & error behavior:** Custom delete preserves past session names (snapshot).
- **Accessibility:** High-contrast readable cues.

## S-38 — Active Workout Session (Full-Screen)
- **Purpose:** Distraction-free, crash-safe live gym logger with integrated rest timer.
- **Entry points:** `Start workout` (`S-13`/`S-33`/`S-34`), `Resume` banner.
- **Main content:**
  ```text
  +--------------------------------+
  | [v] Upper A  00:18:42  [Finish]|
  +--------------------------------+
  | Bench Press (Prev: 60kg x 8)   |
  | Set | Prev   | kg   | Reps | ✓ |
  |  1  | 60 x 8 | [60] | [8]  |[✓]|
  |  2  | 60 x 8 | [60] | [ ]  |[ ]|
  | [+ Add set]   [Exercise note]  |
  +--------------------------------+
  | Rest Timer: 01:12 [-15][+15][>] |
  +--------------------------------+
  | [+ Add exercise]  [Discard]    |
  +--------------------------------+
  ```
- **Primary action:** Check off sets / `Finish` → `S-39`.
- **Secondary actions:** Rest timer controls, `+ Add exercise` (`S-36`), Pause/Minimize (`v` returns to app keeping session saved!), `Discard` (confirmation dialog).
- **Navigation behavior:** Root navigator (hides bottom tabs). **Every set auto-saves immediately to DB** for OS-kill/accidental-exit recovery!
- **Important states:** In-progress, Rest timer running, Resumed after crash/restart.
- **Validation & error behavior:** Reject negative weights/reps; confirm before discarding logged sets.
- **Accessibility:** Tabular numbers, large `48 dp+` checkboxes & timer controls, high-contrast dark mode.

## S-39 — Finish Workout Summary
- **Purpose:** Calm session wrap-up with optional notes and transparent non-medical progression hint.
- **Entry points:** `Finish` in `S-38`.
- **Main content:** Elapsed duration, completed exercises/sets/volume summary, editable date/time & session note, optional transparent rules-based note (*"General training cue based on recent logs — not medical advice"*).
- **Primary action:** `Save & Done` → `S-33` / `S-13`.
- **Secondary actions:** `Resume editing` → `S-38`.
- **Navigation behavior:** Commits `status = completed` atomically, recalculates calendar/achievements/league.
- **Important states:** Normal complete, Very short/0-set session confirm.
- **Validation & error behavior:** If 0 sets checked, ask *Discard or mark incomplete?*
- **Accessibility:** Concise recap read cleanly by TalkBack/VoiceOver.

## S-40 — Workout History & Historical Edit
- **Purpose:** Review and edit any past completed session cleanly.
- **Entry points:** `S-33`, Calendar day detail (`S-48`).
- **Main content:** Reverse-chronological session list with filter by plan/date; tap session → edit sets, weights, reps, duration, rest, notes, or delete session.
- **Primary action:** `Save edits`.
- **Secondary actions:** `Delete session` (confirm).
- **Navigation behavior:** Historical edits immediately recalculate analytics, calendar, achievements, and Local League.
- **Important states:** Empty history, Edited past record.
- **Validation & error behavior:** Canonical `kg` unit preserved without rounding drift.
- **Accessibility:** Large editable fields, tabular numbers.

## S-41 — Workout Analytics
- **Purpose:** Simple, honest training consistency & progression views.
- **Entry points:** `S-33`, `S-54`.
- **Main content:** Period selector, sessions completed + planned rest days respected, exercise picker → progression chart (gaps for unlogged periods), accessible text summary.
- **Primary action:** Pick exercise / switch period.
- **Secondary actions:** `Export report` → `S-54`.
- **Navigation behavior:** Standard stack.
- **Important states:** Empty, Limited data, Populated.
- **Validation & error behavior:** Zero claims of injury prevention or clinical prescription.
- **Accessibility:** Pattern/label cues + table view toggle.
