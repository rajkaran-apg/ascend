---
title: Wireframes — Onboarding and Profiles (S-01 to S-12)
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - wireframe
  - milestone-8
---

# Low-Fidelity Wireframes: Launch, Onboarding & Profiles (`S-01`–`S-12`)

---

## S-01 — Splash Screen
- **Purpose:** Instant calm launch while initializing encrypted local DB, temp cleanup, and active profile check.
- **Entry points:** Cold app launch (new or returning user).
- **Main content:**
  ```text
  +--------------------------------+
  |                                |
  |         [ ASCEND MARK ]        |
  |             ASCEND             |
  |                                |
  |   (subtle init indicator if    |
  |       startup > 400 ms)        |
  +--------------------------------+
  ```
- **Primary action:** Automatic transition (no tap needed).
- **Secondary actions:** None.
- **Navigation behavior:** → `S-02` (first launch), `S-10` (multi-profile chooser), `S-12` (locked profile), `S-13` (ready), or Storage Recovery (`system-states-and-error-flows.md`).
- **Important states:** Fast launch (< 400 ms), delayed migration init (calm status label), DB/key error recovery.
- **Validation & error behavior:** Fail closed on unreadable DEK / failed migration — never silently wipe DB.
- **Accessibility:** Concise semantic label `"Loading ASCEND"`; static mark in reduced motion.

## S-02 — Welcome Screen
- **Purpose:** Warm first impression with zero login gate.
- **Entry points:** From `S-01` when no profile exists.
- **Main content:**
  ```text
  +--------------------------------+
  |         [ ASCEND MARK ]        |
  |             ASCEND             |
  |  Eat with discipline.          |
  |  Train with purpose.           |
  |  Become unstoppable.           |
  |                                |
  |  [  Get started  ]  (Primary)  |
  |    Restore encrypted backup    |
  +--------------------------------+
  ```
- **Primary action:** `Get started` → `S-03`.
- **Secondary actions:** `Restore encrypted backup` → `S-58` (restore flow).
- **Navigation behavior:** Forward to `S-03`; no back.
- **Important states:** Normal, Dark/Light parity.
- **Validation & error behavior:** None.
- **Accessibility:** Scales cleanly to `2.0×`; clear reading order; `48 dp+` buttons.

## S-03 — Intro to ASCEND (3-Card Pager)
- **Purpose:** Explain offline-first privacy, balanced discipline, and local Smart Import in 10 seconds.
- **Entry points:** From `S-02`.
- **Main content:** Swipeable 3-card pager (`1. Works 100% offline`, `2. Balance & rest days count`, `3. Import plans privately on-device`), dot indicator + `Back` / `Next` / `Skip`.
- **Primary action:** `Next` / `Continue` → `S-04`.
- **Secondary actions:** `Skip` → `S-04`.
- **Navigation behavior:** Swipe or buttons; back returns to `S-02`.
- **Important states:** Cards 1, 2, 3.
- **Validation & error behavior:** None.
- **Accessibility:** Explicit `Next`/`Back` buttons (never swipe-only!); page count announced (`Page 1 of 3`).

## S-04 — Privacy & Local-Data Explanation
- **Purpose:** Clear plain-language privacy promise and non-medical disclaimer acknowledgment.
- **Entry points:** From `S-03`; Settings → Privacy.
- **Main content:** Bullet icons (`No account or phone needed`, `Data stays encrypted on this device`, `No ads or cloud AI uploads`, `Not medical advice`), compact link to full Terms/Privacy preview, checkbox *"I understand ASCEND is a personal tracking tool, not medical advice."*
- **Primary action:** `Agree & Continue` → `S-05` (onboarding) / `Done` (Settings).
- **Secondary actions:** Expand full disclaimer summary.
- **Navigation behavior:** Back to `S-03` or Settings.
- **Important states:** Unchecked / Checked / Read-only view from Settings.
- **Validation & error behavior:** Gentle inline cue if user taps Continue before checking acknowledgment.
- **Accessibility:** Plain short sentences for ages 12–65; `48 dp` checkbox hit area.

## S-05 — Create Local Profile
- **Purpose:** Create an isolated local profile using **only a display alias**.
- **Entry points:** From `S-04` (onboarding) or `S-10` (`Add profile`).
- **Main content:** Single labeled input `Display name / alias` (no email, phone, password, or mandatory body metrics!), subtle note *"Stored locally only."*
- **Primary action:** `Continue` → `S-06`.
- **Secondary actions:** `Cancel` (when opened from `S-10`).
- **Navigation behavior:** Push `S-06`.
- **Important states:** Empty, Filled, Duplicate alias warning.
- **Validation & error behavior:** Required trimmed 1–30 chars; soft warning if another profile shares the exact alias.
- **Accessibility:** Persistent input label; clear error text below field.

## S-06 — Profile Customization
- **Purpose:** Optional visual identity & units.
- **Entry points:** From `S-05`.
- **Main content:** Original avatar/character picker grid (`KAI`, `MIRA`, `SORA`, `TAKU` or simple initials), `Minimal mode (hide characters)` toggle, `Units` segmented control (`Metric kg/ml` | `Imperial lb/oz`).
- **Primary action:** `Continue` → `S-07`.
- **Secondary actions:** `Skip for now` → `S-07`.
- **Navigation behavior:** Push `S-07`.
- **Important states:** Character selected, Minimal mode ON.
- **Validation & error behavior:** Sensible defaults (`Metric`, initials) if skipped.
- **Accessibility:** Each avatar announces name + archetype; selected state uses checkmark + border.

## S-07 — Optional Goals & Preferences (Skippable)
- **Purpose:** Lightly seed optional daily water/sleep targets without imposing deficits or collecting sensitive health info.
- **Entry points:** From `S-06`.
- **Main content:** Header *"Optional — change anytime"*, gentle Daily Water Goal stepper/input, Sleep Target Window picker, Focus Pillar chips (`Nutrition`, `Hydration`, `Workouts`, `Sleep`, `Reflection`).
- **Primary action:** `Save & Continue` → `S-08`.
- **Secondary actions:** `Skip all` → `S-08` (neutral defaults, zero guilt).
- **Navigation behavior:** Push `S-08`.
- **Important states:** Skipped, Partially filled, Unusual value gentle notice.
- **Validation & error behavior:** Neutral warning on extreme water target; accepts positive bounded values only.
- **Accessibility:** Large stepper buttons, plain unit labels.

## S-08 — Notification Permission Explainer
- **Purpose:** Explain local reminder benefits *before* invoking OS permission dialog.
- **Entry points:** From `S-07`; first time enabling reminder in `S-56`.
- **Main content:** Calm icon, 3 bullets (*Local on-device only*, *Quiet hours respected*, *Turn off anytime*), `Enable reminders` (triggers OS dialog) and `Not now`.
- **Primary action:** `Enable reminders` → OS prompt → `S-09`.
- **Secondary actions:** `Not now` → `S-09` (reminders stay off cleanly).
- **Navigation behavior:** Never traps user if OS permission denied.
- **Important states:** Allowed, Denied (calm notice — *"No problem, you can enable later in Settings"*).
- **Validation & error behavior:** Handles permanent denial without error alarms.
- **Accessibility:** Plain language, no manipulative dark patterns.

## S-09 — Initial Dashboard Setup & Ready
- **Purpose:** Celebrate completion lightly and surface Smart Plan Import immediately.
- **Entry points:** From `S-08`.
- **Main content:** Brief check/welcome message (*"You're all set, `<Alias>`!"*), compact summary (`Offline-ready`, `Data on this device`), two clear choices: `Go to Home` (Primary) and `Import a plan file` (Secondary, `ON-DEVICE` pill).
- **Primary action:** `Go to Home` → `S-13` (clears onboarding stack).
- **Secondary actions:** `Import a plan file` → `S-15`.
- **Navigation behavior:** Replaces stack so pressing Back never returns into onboarding.
- **Important states:** Complete.
- **Validation & error behavior:** Commits `onboarding_completed = true` atomically.
- **Accessibility:** Clear focus on heading; reduced-motion friendly.

## S-10 — Profile Switcher / Manager
- **Purpose:** Switch between, add, or manage isolated local profiles on one device.
- **Entry points:** Active profile chip on Home (`S-13`), More menu (`S-55`), launch when chooser enabled.
- **Main content:** Profile card list (`Avatar`, `Alias`, `Active` badge or `Lock` icon, `Edit` icon button), `+ Add profile` button, toggle *"Ask who's using ASCEND on launch"*.
- **Primary action:** Tap profile → `S-12` (if locked) or `S-13` (active).
- **Secondary actions:** `Add profile` → `S-05`; `Edit` → `S-11`.
- **Navigation behavior:** Prompts if outgoing profile has unsaved draft/active workout; clears RAM caches on switch.
- **Important states:** 1 profile, multiple profiles, locked profile.
- **Validation & error behavior:** Never previews private health stats of non-active/locked profiles.
- **Accessibility:** Announces `"<Alias>, locked profile"` / `"Active profile"`.

## S-11 — Edit Profile & Lock Settings
- **Purpose:** Edit alias, avatar, units, Local League opt-in, optional PIN/biometric lock, or initiate deletion.
- **Entry points:** From `S-10`, Settings (`S-57`).
- **Main content:** Form fields (`Alias`, `Avatar`, `Units`, `Minimal mode`), `Include in Local League` toggle (note: *"Device-local only; reflections & weights never shared"*), `Profile Lock` section (`Set/Change PIN`, `Use Biometrics`, honest no-cloud-recovery warning), subtle `Delete profile` danger button at bottom.
- **Primary action:** `Save changes`.
- **Secondary actions:** `Delete profile` → `S-59`.
- **Navigation behavior:** Back prompts if unsaved edits.
- **Important states:** Lock off, Lock on, Biometrics unavailable on device.
- **Validation & error behavior:** Confirm PIN matches twice; warn honestly that forgotten PIN cannot be emailed.
- **Accessibility:** Clear separation between Save and destructive Delete.

## S-12 — Profile Unlock Gate (PIN / Biometric)
- **Purpose:** Privacy gate for locked local profiles on shared devices.
- **Entry points:** Launch (`S-01`) or profile switch (`S-10`) when target profile has lock enabled.
- **Main content:** Neutral avatar + alias (zero health/journal info!), masked PIN dots, accessible numeric keypad (`0–9`, Backspace, Biometric key if enabled), `Switch profile` link.
- **Primary action:** Enter PIN / tap Biometric → unlock target route.
- **Secondary actions:** `Switch profile` → `S-10`.
- **Navigation behavior:** Blocks protected routes until unlocked; resumes deep link safely afterward.
- **Important states:** Idle, Wrong PIN shake (subtle + text error!), Temporary cooldown timer (`Wait 30s`).
- **Validation & error behavior:** Never reveals PIN hint/hash; escalating cooldown after repeated misses.
- **Accessibility:** Numeric keys ≥ `56 dp`, VoiceOver/TalkBack password-safe masking (never echoes spoken digits in public).
