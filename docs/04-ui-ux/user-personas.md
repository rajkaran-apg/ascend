---
title: User Personas
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - personas
  - milestone-8
---

# User Personas

## Purpose

Defines 6 practical planning personas grounded directly in ASCEND's confirmed product requirements (`docs/00-project-overview/TARGET_AUDIENCE.md`, `docs/01-requirements/`). **These are planning aids — not fabricated user research.**

## Persona Matrix

### P1 — The Beginner Starting Out (*Approx. 28, working adult*)
- **Main goals:** Build simple daily habits (water, walking/light workouts, regular sleep) without feeling overwhelmed or judged.
- **Common tasks:** Quick hydration taps, checking off one planned habit, reading plain-language guidance, viewing weekly calendar wins.
- **Potential difficulties:** Fitness jargon (macros, RPE, split terms), complex multi-step forms, fear of "breaking a streak" after a busy day.
- **Most-used features:** Home dashboard, Hydration, Discipline Calendar, simple Workouts, Motivational Characters, Onboarding.
- **Accessibility notes:** Plain labels, forgiving empty states, comfortable tap targets, encouraging rest-day language, optional minimal onboarding.

### P2 — The Regular Gym-Goer (*Approx. 23, active lifter*)
- **Main goals:** Log progressive workouts fast offline in low-signal gyms, track protein/calories accurately, fix mistyped past sets/meals cleanly.
- **Common tasks:** Starting planned workout, checking previous session numbers, running rest timer, copying planned meal → actual consumed, editing quantities.
- **Potential difficulties:** Slow multi-tap logging, losing an active workout if the app closes, dark-gym readability, unreliable gym internet.
- **Most-used features:** Workouts, Active Session, Nutrition (Planned vs. Actual), Reports, Dark theme.
- **Accessibility notes:** High-contrast dark mode, tabular numbers, one-handed thumb reach, crash-safe draft session recovery.

### P3 — The Student Managing Fitness & Studies (*Approx. 16–21*)
- **Main goals:** Stay consistent with hydration, sleep duration, and short workouts around exams — without toxic diet pressure or intrusive notifications.
- **Common tasks:** Quiet-hours-aware reminders, evening reflection, quick sleep check-in, checking balanced achievements, studying offline.
- **Potential difficulties:** Notification spam during class, guilt over skipped exam days, unsafe calorie-deficit goals (especially ages 12–17!).
- **Most-used features:** Hydration, Sleep & Recovery, Daily Reflection, Notifications, Discipline Calendar, Achievements.
- **Accessibility & safety notes:** Zero aggressive deficit pushing, rest/recovery days respected, clear non-medical disclaimers, neutral lock-screen copy.

### P4 — The Consistency & Discipline Builder (*Approx. 35–58*)
- **Main goals:** Maintain long-term balanced routines across sleep, hydration, movement, nutrition awareness, and evening reflection.
- **Common tasks:** Reviewing monthly trends, reading Discipline Calendar, exporting clean PDF reports, journaling privately, checking Local League personal benchmarks.
- **Potential difficulties:** Tiny dense text, low-contrast glass overlays, confusing icon-only navigation, complex nested menus.
- **Most-used features:** Home, Discipline Calendar, Daily Reflection, Analytics & Reports (PDF/CSV), Sleep & Recovery.
- **Accessibility notes:** Dynamic font scaling up to `2.0×`, crisp Light & Dark themes, opaque glass fallback, labeled bottom nav tabs, tabular report readability.

### P5 — The Plan Importer (*Any age, has a coach/self-made PDF, XLSX, DOCX, or screenshot*)
- **Main goals:** Move an existing workout/nutrition plan into ASCEND quickly **without manually retyping everything or uploading private files to cloud AI**.
- **Common tasks:** Selecting local file, reviewing flagged uncertainties, fixing misread units/quantities, resolving duplicates, approving draft schedule.
- **Potential difficulties:** Messy OCR output, unclear confidence warnings, fear of corrupting an existing plan on cancel, unparseable formats.
- **Most-used features:** Smart Plan Import, Nutrition Plans, Workout Plans.
- **Accessibility notes:** Clear `NEEDS REVIEW` icon + text badges, step-by-step progress, safe cancel without data loss, high-contrast editable draft fields.

### P6 — The Multi-Profile Household Manager (*Shared tablet/phone, ages 12–65*)
- **Main goals:** Keep separate private local profiles for family members without creating emails/accounts, optionally locking personal profiles, backing up safely.
- **Common tasks:** Creating/switching profiles, setting optional PIN/biometric lock, opting in/out of Local League, running encrypted local backups, deleting an old profile cleanly.
- **Potential difficulties:** Accidentally logging into the wrong profile, seeing another person's reflection/weight, confusing backup conflict prompts.
- **Most-used features:** Multiple Profiles, Profile Lock, Local League, Backup & Restore, Settings.
- **Accessibility notes:** Unmistakable active profile avatar + name on Home, clear destructive delete confirmation, plain warning about forgotten PINs/backup passphrases.

## Related Documents

- [[TARGET_AUDIENCE]]
- [[information-architecture]]
- [[onboarding-user-flow]]
- [[accessibility-guidelines]]
