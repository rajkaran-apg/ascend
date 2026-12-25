---
title: Wireframes — Home & Smart Import (S-13 to S-21)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - wireframe
  - milestone-8
---

# Low-Fidelity Wireframes: Home Dashboard & Smart Plan Import (`S-13`–`S-21`)

---

## S-13 — Home Dashboard
- **Purpose:** Calm 2-second daily check-in and fast one-handed logging hub.
- **Entry points:** Tab 1 (`Home`), post-onboarding (`S-09`), unlock (`S-12`).
- **Main content (Default Phone Wireframe):**
  ```text
  +--------------------------------+
  | Good morning, <Alias>  [Avatar]|
  | Fri, 25 Dec          [Customize]|
  +--------------------------------+
  | (Optional active workout banner)|
  +--------------------------------+
  | [ Hero Focus Card (subtle glass)|
  |   (  68%  )   Balanced day     |
  |    ring       [1 rest banked]  |
  |   "Steady pace counts."        |
  +--------------------------------+
  | [New-user Smart Import Banner] |
  | Have a plan? Import on-device  |
  | [ Import plan ]      [Dismiss] |
  +--------------------------------+
  | Quick: [+250ml][Meal][Workout] |
  +--------------------------------+
  | Workout: Upper A [Start]       |  <- OR calm [REST DAY] card
  | Nutrition: 1,240 kcal (logged) |
  |            Planned: 2,000 kcal |
  | Hydration: 1,500 / 2,500 ml    |
  +--------------------------------+
  | v More for today (collapsed)   |
  |   Sleep & Recovery · Reminder  |
  |   Daily Reflection             |
  +--------------------------------+
  | Home | Track | Cal | Ins | More|
  +--------------------------------+
  ```
- **Primary action:** Contextual quick log (`+250 ml`, `Start workout`, or `Import plan`).
- **Secondary actions:** Tap any card → pillar screen; `Avatar` → `S-10`; `Customize` → `S-14`; expand `More for today`.
- **Navigation behavior:** Persistent 5-tab shell.
- **Important states:** New-user empty, Normal mid-day, Completed/Balanced, Planned Rest Day, Active Workout running, Offline (identical — zero error banner!).
- **Validation & error behavior:** Quick-add water triggers Undo snackbar; DB read failure shows calm retry card.
- **Accessibility:** Cards wrap cleanly at `2.0×` scaling; quick buttons ≥ `48 dp`; ring announces percentage + rest-day context.

## S-14 — Dashboard Customization Sheet
- **Purpose:** Let users hide/show and reorder Home cards cleanly.
- **Entry points:** `Customize` icon on `S-13`; Settings (`S-57`).
- **Main content:** Card checklist with eye/toggle switch + Up/Down move buttons + drag handles (`Workout`, `Nutrition`, `Hydration`, `Sleep`, `Reminder`, `Reflection`, `Character note`, `Smart Import banner`), `Reset defaults`.
- **Primary action:** `Save layout`.
- **Secondary actions:** `Reset defaults`, dismiss sheet.
- **Navigation behavior:** Bottom sheet returning to `S-13`.
- **Important states:** Customized, Default.
- **Validation & error behavior:** At least one card remains visible (or shows clean empty prompt).
- **Accessibility:** Explicit Move Up/Down buttons alongside drag handles for TalkBack/VoiceOver.

## S-15 — Smart Plan Import Hub & Format Guide
- **Purpose:** Clear, reassuring entry point explaining local-only parsing and supported formats.
- **Entry points:** Onboarding (`S-09`), Home banner (`S-13`), Track hub (`S-22`), Nutrition/Workout plans, More (`S-55`).
- **Main content:**
  ```text
  +--------------------------------+
  | < Smart Plan Import [ON-DEVICE]|
  | Processed locally on this phone|
  | Your files are never uploaded. |
  |                                |
  | [ Select local file ] (Primary)|
  |                                |
  | Supported formats:             |
  | • Text/Tables: TXT CSV XLSX    |
  | • Documents: DOCX PDF          |
  | • Images/Scans: JPG PNG (OCR)  |
  |                                |
  | Pending Drafts (1) -> Resume   |
  +--------------------------------+
  ```
- **Primary action:** `Select local file` (OS file/photo picker).
- **Secondary actions:** `Resume pending draft` → `S-17`; `Download sample CSV template` (optional local helper); format tips expander.
- **Navigation behavior:** Full-screen focus flow.
- **Important states:** No drafts, Pending draft waiting, Tier note if OCR/format pending rollout.
- **Validation & error behavior:** Cancelling picker returns cleanly with zero error; unsupported file type routes to `S-21`.
- **Accessibility:** Explicit format list + plain privacy copy.

## S-16 — Import Validation & Extraction Progress
- **Purpose:** Transparent progress feedback separating text extraction from page-by-page local OCR.
- **Entry points:** Immediately after selecting a file in `S-15`.
- **Main content:** File badge (`workout.pdf · 2.4 MB`), step checklist (`Validating → Reading on-device → Flagging uncertainties`), progress bar (determinate page-by-page e.g. `Page 2 of 6` for OCR/scans), calm OCR accuracy reminder when image/scan detected, `Cancel import` button.
- **Primary action:** `Cancel import` (user escape hatch).
- **Secondary actions:** None.
- **Navigation behavior:** Auto-advances to `S-17` on completion or `S-21` on error; Cancel wipes temp copy and returns to `S-15`.
- **Important states:** Validating, Text parsing, OCR page-by-page.
- **Validation & error behavior:** Oversized/zip-bomb/corrupt/password-protected files abort safely → `S-21` (existing plans untouched!).
- **Accessibility:** Live progress announcements; static bar on reduced motion.

## S-17 — Extracted Draft Review & Plan Type
- **Purpose:** Mandatory human-review stage before **anything** touches active plans.
- **Entry points:** From `S-16` or resuming a saved draft on `S-15`.
- **Main content:**
  ```text
  +--------------------------------+
  | < Review Draft        [Cancel] |
  | Detected: [Workout Plan v]     |
  | [!] 3 items need review        |
  | [All] [Needs review] [Skipped] |
  |                                |
  | [x] Push Day — Bench Press     |
  |     Extracted: 3 x 8-10 @ ?    |
  |     [!] UNKNOWN WEIGHT  [Edit] |
  |                                |
  | [x] Squat — 4 x 5              |
  |     Suggested: rest 120s [Edit]|
  +--------------------------------+
  | [ Continue to Preview ]        |
  +--------------------------------+
  ```
- **Primary action:** `Continue to Preview` → `S-19` (if conflicts) or `S-20`.
- **Secondary actions:** Change detected plan type (`Workout` / `Nutrition`), filter `Needs review`, include/reject checkbox per item, tap item → `S-18`, `Cancel` (prompts discard).
- **Navigation behavior:** Full-screen; back asks *Save draft / Discard / Keep reviewing*.
- **Important states:** Clean draft, Flagged warnings, Low OCR confidence, All items rejected.
- **Validation & error behavior:** Blocks approval of items carrying `MISSING_REQUIRED` until edited or unchecked/rejected. **Never fills missing nutrition/weight with `0`.**
- **Accessibility:** `Extracted` vs `Suggested` vs `Unknown` paired with distinct icons + text; full-row `48 dp+` tap targets.

## S-18 — Edit Extracted Item Sheet
- **Purpose:** Fix, verify, or reject one extracted workout or meal item.
- **Entry points:** Tap item / `Edit` in `S-17`.
- **Main content:** Original raw snippet box (`Extracted text: "..."`), editable structured fields (name, meal slot/day, quantity/unit or sets/reps/weight/rest, nullable optional macros), explicit warning banners for flagged fields, `Mark verified` / `Reject item`.
- **Primary action:** `Save item`.
- **Secondary actions:** `Reject item`, `Keep blank (unknown)`, `Cancel`.
- **Navigation behavior:** Modal sheet returning to `S-17`.
- **Important states:** Missing required field, Low OCR confidence highlight, Catalog match picker.
- **Validation & error behavior:** Validates positive numeric bounds while allowing optional nutrition/weight fields to remain `NULL`.
- **Accessibility:** Keyboard-safe scroll; error text directly beneath field.

## S-19 — Duplicate & Conflict Resolution Sheet
- **Purpose:** Resolve collisions against existing local plans safely.
- **Entry points:** From `S-17` when duplicates or overlapping schedules exist.
- **Main content:** Side-by-side compact comparison (`Existing plan item` vs `Incoming draft item`), clear radio choice per conflict: `Keep existing` · `Replace with draft` · `Add as separate copy`.
- **Primary action:** `Apply & Preview` → `S-20`.
- **Secondary actions:** `Back to review` → `S-17`.
- **Navigation behavior:** Full-screen or tall sheet → `S-20`.
- **Important states:** 1 conflict, multiple conflicts.
- **Validation & error behavior:** Defaults safely to `Keep existing` or `Add copy` — never silently overwrites!
- **Accessibility:** Grouped radio semantics clearly announcing existing vs. incoming values.

## S-20 — Generated Schedule Preview & Approval
- **Purpose:** Final human sign-off before committing imported records atomically.
- **Entry points:** From `S-17` / `S-19`.
- **Main content:** Compact read-only preview grouped by day/meal slot (`Mon: Push A`, `Daily: Breakfast/Lunch...`), summary counts (`12 items added · 2 skipped · 1 with unknown macros`), clear statement *"Existing unrelated plans will not be changed."*
- **Primary action:** `Approve & Save Locally` → atomic commit → `S-21` (success + link to view imported plan).
- **Secondary actions:** `Back to Edit` → `S-17`; `Cancel import`.
- **Navigation behavior:** Full-screen focus flow.
- **Important states:** Ready to approve, Saving progress.
- **Validation & error behavior:** Transaction failure rolls back completely → `S-21` error state.
- **Accessibility:** Summary announced cleanly at top before day list.

## S-21 — Import Result / Error Summary
- **Purpose:** Clear confirmation on success or honest recovery guidance on failure.
- **Entry points:** From `S-16` (validation/parse error) or `S-20` (save result).
- **Main content:** Success (`Imported X items into <Plan> — temp file removed`, button `View imported plan`) OR Error (plain-language reason e.g. *"Password-protected PDF cannot be read offline"*, reassurance *"Your existing plans were not changed"*, `Try another file` / `Create manually`).
- **Primary action:** `View imported plan` (success) / `Try another file` (error).
- **Secondary actions:** `Go to Home`.
- **Navigation behavior:** Clears import draft stack on success.
- **Important states:** Success, Unsupported format, Corrupt/encrypted file, Low disk space, Empty OCR text.
- **Validation & error behavior:** Zero technical stack traces shown.
- **Accessibility:** Live region announces final outcome.
