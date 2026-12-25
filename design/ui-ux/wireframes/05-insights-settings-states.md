---
title: Wireframes — Insights, Settings & System States (S-49 to S-60)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - wireframe
  - milestone-8
---

# Low-Fidelity Wireframes: Insights, Settings, Backup & Legal (`S-49`–`S-60`)

---

## S-49 — Insights Hub
- **Purpose:** Clean gateway to Reports/Analytics, Achievements, and Local League.
- **Entry points:** Tab 4 (`Insights`).
- **Main content:** Three rich summary cards: `Reports & Export` (quick period count → `S-54`), `Achievements` (`X earned` → `S-50`), `Local League [LOCAL]` (personal benchmark or opted-in rank → `S-52`).
- **Primary action:** Tap any hub card.
- **Secondary actions:** Quick jump to Combined Monthly Report.
- **Navigation behavior:** Persistent 5-tab shell.
- **Important states:** Early empty user (encouraging prompts), Active user.
- **Validation & error behavior:** N/A.
- **Accessibility:** Prominent `LOCAL` text label on league card.

## S-50 — Achievements Dashboard & Categories
- **Purpose:** Celebrate sustainable consistency milestones without harmful badges.
- **Entry points:** `S-49`.
- **Main content:** Progress header (`X / Y earned`), horizontal category chips (`All`, `Consistency`, `Nutrition`, `Hydration`, `Training`, `Recovery`, `Ownership`), responsive grid of Unlocked (full accent + check + date) & Locked (calm outline + progress bar) cards.
- **Primary action:** Tap any badge → `S-51`.
- **Secondary actions:** Filter categories.
- **Navigation behavior:** Standard stack.
- **Important states:** Zero earned yet, Mixed progress.
- **Validation & error behavior:** Zero overtraining, undereating, or excess-water badges!
- **Accessibility:** Switches 2-col → 1-col at large text scale; status announced clearly.

## S-51 — Achievement Detail Sheet
- **Purpose:** Show exact criteria, progress, and health-safety framing for one badge.
- **Entry points:** Tap card in `S-50`.
- **Main content:** Emblem, title, `Unlocked <date>` or `Progress: 4 / 7`, exact rule description, optional safety caption (e.g., *"Capped at healthy daily goal"*).
- **Primary action:** `Close`.
- **Secondary actions:** Jump to relevant pillar.
- **Navigation behavior:** Bottom sheet.
- **Important states:** Locked, Unlocked.
- **Validation & error behavior:** N/A.
- **Accessibility:** Clean focus order.

## S-52 — Local League Overview & Rankings (`LOCAL`)
- **Purpose:** Transparent, privacy-safe, **device-local** ranking (or single-profile self-benchmark).
- **Entry points:** `S-49`.
- **Main content:**
  ```text
  +--------------------------------+
  | < Local League        [Scoring]|
  | [LOCAL] On this device only    |
  | Not a global online leaderboard|
  | Period: [ This Week | Month ]  |
  |                                |
  | (If 1 profile: Personal Best   |
  |  vs. Last Week comparison)     |
  | (If 2+ opted-in profiles:)     |
  | #1   Alias A    575 / 700 pts  |
  | #1T  Alias B    575 / 700 pts  |
  | #3   Alias C    500 / 700 pts  |
  |                                |
  | [ My League Visibility: ON ]   |
  +--------------------------------+
  ```
- **Primary action:** Inspect standing / tap `Scoring` → `S-53`.
- **Secondary actions:** Switch Week/Month; toggle own opt-in visibility.
- **Navigation behavior:** Standard stack.
- **Important states:** Single-profile benchmark, Multi-profile rankings, Exact tie (`T`), All opted out.
- **Validation & error behavior:** **Never shows private reflections, weights, or meal contents!**
- **Accessibility:** Explicit `LOCAL` banner announced first; tabular points.

## S-53 — Local League Detail & Scoring Breakdown Sheet
- **Purpose:** Total transparency on capped points and deterministic tie-breakers.
- **Entry points:** `Scoring` or tap row in `S-52`.
- **Main content:** Table (`Nutrition logged: max 25`, `Hydration ≤ 100%: max 25`, `Workout OR Rest Day: max 25`, `Sleep check-in: max 25` → **max 100 pts/day**, zero excess bonus), exact tie-breaker order, privacy guarantee note.
- **Primary action:** `Close`.
- **Secondary actions:** Link to `S-11` visibility toggle.
- **Navigation behavior:** Bottom sheet.
- **Important states:** Proposed scoring label until `ADR-014` ratified.
- **Validation & error behavior:** N/A.
- **Accessibility:** Clean structured table readout.

## S-54 — Reports & Analytics Builder + Preview/Export
- **Purpose:** Daily/weekly/monthly pillar & combined reports + offline PDF/CSV export & share.
- **Entry points:** `S-49`, `S-29`, `S-32`, `S-41`, `S-44`, `S-58`.
- **Main content:** Active profile chip, Period (`Daily` | `Weekly` | `Monthly`), `< Date Range >`, Type chips (`Combined`, `Nutrition`, `Hydration`, `Workouts`, `Sleep`, `Discipline`), optional `Compare prior period` toggle (labeled *Descriptive — not causation*), chart + `View as table` toggle + completeness note + disclaimer, Export panel (`PDF Light-Paper` | `CSV Safe`, `Include private reflections` toggle **OFF by default**).
- **Primary action:** `Preview & Export` → determinate progress → `Save to device` / `Share`.
- **Secondary actions:** `View data as table`, toggle reflection inclusion.
- **Navigation behavior:** Full-screen PDF preview returns cleanly; temp file swept afterward.
- **Important states:** No data for period, Partial data warning, Generating PDF, Export cancelled (normal!), Storage full error.
- **Validation & error behavior:** Missing days never averaged as `0`; CSV neutralizes formula prefixes.
- **Accessibility:** Table alternative for every chart; clear non-medical disclaimer.

## S-55 — More Menu
- **Purpose:** Secondary navigation hub for profiles, Smart Import, settings, backup, and legal info.
- **Entry points:** Tab 5 (`More`).
- **Main content:** Profile card (`S-10`), `Smart Plan Import [ON-DEVICE]` (`S-15`), `Notifications` (`S-56`), `Backup & Restore` (`S-58`), `Settings` (`S-57`), `About, Privacy & Disclaimers` (`S-60`).
- **Primary action:** Tap any row.
- **Secondary actions:** None.
- **Navigation behavior:** Persistent 5-tab shell.
- **Important states:** Normal, Pending import draft badge.
- **Validation & error behavior:** N/A.
- **Accessibility:** Standard `52 dp+` grouped list rows.

## S-56 — Notifications & Quiet Hours Hub
- **Purpose:** Manage all 100% local reminders with clear permission-denied fallback.
- **Entry points:** `S-55`, `S-30`, `S-42`, `S-57`.
- **Main content:** OS permission status card (if denied → `Open device settings`), `Pause all reminders` toggle, per-category toggles & schedule rows (`Hydration` w/ auto-stop at goal, `Workouts`, `Meals`, `Sleep`, `Reflection`), `Quiet Hours` window (`22:00–07:00`), honest note on OEM battery timing.
- **Primary action:** Toggle / edit reminder category.
- **Secondary actions:** `Open device settings` (when denied).
- **Navigation behavior:** Standard stack.
- **Important states:** Enabled, Permission denied, All paused.
- **Validation & error behavior:** Validates quiet-hour window clearly; zero guilt/shame copy.
- **Accessibility:** Clear switch + time readout semantics.

## S-57 — Settings
- **Purpose:** App-wide and profile preferences in clear flat groups.
- **Entry points:** `S-55`.
- **Main content:** `Appearance` (System/Dark/Light, Reduced transparency fallback), `Language & Units` (Language provisional, Metric/Imperial, Week start), `Companion & Home` (Standard/Minimal characters, Customize Home → `S-14`), `Privacy & Security` (Profile lock → `S-11`, App-switcher blur, Local data info → `S-04`), shortcuts to `Notifications` (`S-56`), `Backup` (`S-58`), `About & Legal` (`S-60`).
- **Primary action:** Adjust preference (applies immediately with calm feedback).
- **Secondary actions:** Jump to sub-pages.
- **Navigation behavior:** Standard stack.
- **Important states:** Light/Dark live preview.
- **Validation & error behavior:** Never hides legal/privacy items.
- **Accessibility:** Grouped headings + readable subtitles.

## S-58 — Backup, Restore & Export Hub
- **Purpose:** Offline `.ascendbak` encrypted backup creation, safe staged restore, and report export shortcut.
- **Entry points:** `S-02` (restore), `S-55`, `S-57`.
- **Main content:** Two clean cards: **Create Encrypted Backup** (scope: *This profile* or *All profiles*, passphrase input + confirm + strength guide + **zero cloud recovery warning**) and **Restore Encrypted Backup** (pick `.ascendbak` → passphrase → verify → preview → choose *Import as new profile(s)* default or *Replace workspace*), plus link to `Export PDF/CSV` (`S-54`).
- **Primary action:** `Create backup` / `Restore backup`.
- **Secondary actions:** Cancel staging cleanly.
- **Navigation behavior:** Staged verify runs in isolate; live DB untouched until final confirm.
- **Important states:** Encrypting/decrypting progress, Success, Wrong passphrase, Corrupt/tampered file, Newer schema error, Profile conflict choice.
- **Validation & error behavior:** Clear non-jargon errors; never overwrites live data on failed decrypt!
- **Accessibility:** Passphrase show/hide button (`48 dp`), clear strength text (not color only).

## S-59 — Delete Profile Confirmation Dialog
- **Purpose:** Prevent accidental irreversible deletion of a local profile.
- **Entry points:** `S-11`, `S-57`.
- **Main content:** Clear warning listing deleted items (*meals, water, workouts, sleep, reflections, achievements, drafts, reminders, widget data for `<Alias>`*), reassurance (*other profiles stay untouched*), shortcut `Export encrypted backup first`, explicit confirmation checkbox/alias entry.
- **Primary action:** `Delete <Alias> permanently` (disabled until confirmed).
- **Secondary actions:** `Export backup first` (`S-58`), `Cancel`.
- **Navigation behavior:** Dialog; if last profile deleted → returns to `S-02`.
- **Important states:** Unconfirmed, Ready to delete, Deleting.
- **Validation & error behavior:** Unlocks/checks lock state first; atomic cascade delete.
- **Accessibility:** Clear destructive role + explicit named button (never vague `OK`).

## S-60 — Terms, Disclaimers, Licenses & About ASCEND
- **Purpose:** Transparent offline-accessible legal, safety, license, and version info.
- **Entry points:** `S-57`, `S-55`.
- **Main content:** `ASCEND` mark & tagline, version (`0.1.0+1`), Privacy Summary (`S-04`), Terms of Use summary, Health & Fitness Disclaimers, `Open-source licenses` (`showLicensePage`), honest security limits note.
- **Primary action:** Open any document reader.
- **Secondary actions:** Copy version info (diagnostic helper).
- **Navigation behavior:** All readable fully offline!
- **Important states:** Normal (placeholder notice until counsel-reviewed legal docs are finalized).
- **Validation & error behavior:** N/A.
- **Accessibility:** Clean scrollable readable typography.

---

## Shared System States Reference
See [[system-states-and-error-flows]] for standardized wire-level behavior across:
- First-time empty · Normal · Loading/Determinate · Success (+ Undo) · Error (plain language + Retry) · Offline (zero error banner!) · Invalid input · Missing permission · Interrupted/Cancel · Duplicate · Deleted · Corrupted DB/Key fail-closed recovery · Profile switch mid-op · Unexpected app close recovery.
