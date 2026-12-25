---
title: Project Scope
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - overview
---

# Project Scope

## Purpose

Draws a clear boundary between what is **in scope**, **deferred/proposed**, and **out of scope** for ASCEND so planning stays focused and prevents uncontrolled scope creep.

## Current Stage

- **Step 1 (Complete):** Repository and directory skeleton initialized.
- **Step 2 (Current):** Project documentation and Obsidian workspace foundation (Markdown only).
- **Step 3+ (Not Started):** Architecture validation, design system, Flutter scaffolding, and phased implementation.

## In Scope (Confirmed Product Direction)

- Offline-first Android and iOS mobile application.
- Local multi-profile support without email or phone registration.
- Nutrition planning and consumption logging (planned vs. actual separation).
- Hydration tracking, customizable goals, and local reminders.
- Workout planning, session logging, rest timers, history editing, and local rules-based recommendations.
- Sleep duration and subjective recovery logging.
- Daily reflection journaling.
- Discipline calendar integrating habits and recovery/rest days.
- Achievements, milestones, and transparent local leagues/rankings.
- Local Smart Plan Import for supported file formats into editable drafts.
- Daily, weekly, and monthly analytics with local PDF and CSV export and optional native sharing.
- Original anime-inspired motivational characters and content.
- Home-screen widgets and customizable local notifications.
- Local encrypted backup and restore.
- Dark/light themes with accessibility targeting ages ~12–65.

## Proposed / Phased Scope (Needs Prioritization)

- **Phasing candidate — Core MVP vs. Later:**
  - *Candidate MVP:* Profiles, Onboarding, Home Dashboard, Nutrition, Hydration, Workouts, Discipline Calendar, basic Reports, Theme/Settings, local encrypted DB.
  - *Candidate Post-MVP:* Smart Import (especially OCR on JPG/PNG and complex DOCX/XLSX layouts), Sleep & Recovery depth, Daily Reflection prompts, Local League expansion, Motivational Character animations, Home-Screen Widgets, advanced PDF styling.
- **Optional biometric / PIN profile lock** (security convenience; exact UX to be finalized).
- **Multi-language localization** beyond English.

## Out of Scope (Initial Release)

- Mandatory cloud accounts, cloud sync, or server-side database.
- Global online leaderboards, social networking, messaging, or public profiles.
- Cloud-based AI document parsing or remote LLM coaching.
- Third-party ads or third-party tracking/analytics SDKs.
- Wearable sensor sleep-stage diagnosis or medical advice.
- Web or desktop client applications (may be revisited long term).
- Licensed/copyrighted anime characters, art, likenesses, or quotes.

## Related Documents

- [[PRODUCT_OVERVIEW]]
- [[PROJECT_GOALS]]
- [[FEATURE_REQUIREMENTS]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[MILESTONE_TRACKER]]

## Open Questions

- Which exact features are required for **v1.0 release** vs. **v1.1/v1.2**?
- Which Smart Import file formats are mandatory at launch (e.g., TXT/CSV first vs. all of PDF/DOCX/TXT/CSV/XLSX/JPG/PNG)?
