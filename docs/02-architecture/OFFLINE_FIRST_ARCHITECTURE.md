---
title: Offline-First Architecture
project: ASCEND
status: Accepted
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Offline-First Architecture

## Purpose

Formalizes ASCEND's **mandatory offline-first architecture**, clearly separating fully offline app logic, OS-dependent device services, and optional future online capabilities (not part of the baseline app).

## Capability Classification

### 1. Fully Offline Capabilities (Zero Internet Required)
- First-launch onboarding, local profile creation/switching/deletion, optional PIN lock.
- Food & exercise seed catalog lookup + custom items.
- Nutrition planning, actual intake logging, quantity editing, historical recalculation.
- Hydration tracking, goal customization, healthy capping.
- Workout planning, session logging, rest timer (foreground), historical edits, rules-based insights.
- Sleep duration & subjective recovery tracking.
- Private daily reflection journaling and local search.
- Discipline calendar, rest days, streaks, achievements, and **Local** League rankings (same device).
- Smart Plan Import parsing (`TXT`, `CSV`, `XLSX`, `DOCX`, text `PDF`, and `JPG`/`PNG`/scanned PDF when bundled OCR model is enabled).
- Daily, weekly, and monthly analytics; local PDF & CSV report generation.
- Encrypted local backup creation and restore.
- Original motivational characters and bundled dialogue.

### 2. OS-Service-Dependent Local Capabilities (Offline, Subject to OS Rules)
- **Local notifications** (`AlarmManager` / `WorkManager` / `UNUserNotificationCenter`): subject to user permission, Doze/battery savers, exact-alarm limits, and reboot rescheduling.
- **Biometric unlock** (`BiometricPrompt` / `LocalAuthentication`): subject to device hardware & enrollment.
- **Home-screen widgets** (`AppWidget`/Glance · `WidgetKit`): rendered and refreshed on OS schedule, not instant background loops.
- **Document & photo pickers / file saving** (`SAF` / iOS Document Picker): mediated by OS permissions and user selection.
- **Key protection** (`Android Keystore` / `Apple Keychain`): subject to device unlock state (e.g., first unlock after reboot) and hardware backing availability.
- **Native printing & share sheet**: handed off to the OS; receiving apps govern anything after share.

### 3. Optional Future Online Capabilities (NOT in Baseline Architecture)
- Opt-in encrypted cloud sync / cloud backup (would require new ADRs, security review, privacy policy update, and DPDP legal review).
- Global online leaderboards or community challenges (**cannot** exist offline across disconnected devices — Local League must never imply global sync).
- Opt-in external food database updates (if ever added, strictly optional download with offline fallback).

## Core Architectural Guarantees

- **Local authoritative store:** The device's encrypted SQLite database is the sole source of truth.
- **Local bundled assets:** Fonts, icons, character art, seed catalogs, and (if selected) OCR models ship locally inside the app bundle — no first-run cloud download requirement.
- **Time & timezone correctness:** Store UTC event timestamps alongside explicit local calendar day keys (`YYYY-MM-DD`) so travel/DST never scrambles streaks or reports.

## Related Documents

- [[LOCAL_DATA_FLOW]]
- [[NETWORK_INDEPENDENCE]]
- [[OFFLINE_TESTING]]
- [[BACKUP_AND_RESTORE]]
