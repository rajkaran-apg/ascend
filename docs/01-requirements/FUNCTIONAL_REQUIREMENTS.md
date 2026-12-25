---
title: Functional Requirements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - requirements
---

# Functional Requirements

## Purpose

Catalogs high-level functional requirements (`FR-*`) across ASCEND's core capabilities. Individual feature specs inside `docs/05-features/` expand on behavior and edge cases.

## Status Key

- **Confirmed:** Explicitly required by the product vision and Step 2 brief.
- **Proposed:** Recommended capability awaiting review before implementation.

## Functional Requirements Catalog

| ID | Area | Requirement | Status | Reference |
| :--- | :--- | :--- | :--- | :--- |
| `FR-001` | Offline | All core tracking, planning, reporting, and local ranking functions operate without internet access. | Confirmed | [[OFFLINE_FIRST_ARCHITECTURE]] |
| `FR-002` | Profiles | Create, switch, edit, and delete multiple local profiles without requiring email or phone registration. | Confirmed | [[MULTIPLE_PROFILES]] |
| `FR-003` | Profiles | Keep all user records logically separated per profile; deleting a profile cleans up its associated data. | Confirmed | [[PROFILE_DATA_ISOLATION]] |
| `FR-004` | Profiles | Optional PIN or biometric lock for profile access. | Proposed | [[MULTIPLE_PROFILES]] |
| `FR-005` | Nutrition | Support meal planning separately from actual consumed meal logging. | Confirmed | [[NUTRITION]] |
| `FR-006` | Nutrition | Allow editing food entries and quantities, including past records, with recalculation of historical reports. | Confirmed | [[NUTRITION]] |
| `FR-007` | Hydration | Log water intake against customizable hydration goals with local reminder scheduling. | Confirmed | [[HYDRATION]] |
| `FR-008` | Hydration | Prevent rewarding excessive water consumption beyond healthy configured bounds. | Confirmed | [[HYDRATION]] |
| `FR-009` | Workouts | Plan and log exercises, sets, repetitions, weights, durations, rest periods, and notes. | Confirmed | [[WORKOUTS]] |
| `FR-010` | Workouts | Allow editing historical workout logs and provide transparent local rules-based recommendations. | Confirmed | [[WORKOUTS]] |
| `FR-011` | Recovery | Log sleep duration and subjective recovery rating without claiming sensor-based sleep-stage measurement. | Confirmed | [[SLEEP_AND_RECOVERY]] |
| `FR-012` | Reflection | Provide a private daily reflection journal stored locally per profile. | Confirmed | [[DAILY_REFLECTION]] |
| `FR-013` | Calendar | Present a discipline calendar combining logged habits, workouts, nutrition, and planned rest days without marking rest days as failures. | Confirmed | [[DISCIPLINE_CALENDAR]] |
| `FR-014` | Gamification | Award achievements and milestones aligned with healthy consistency. | Confirmed | [[ACHIEVEMENTS]] |
| `FR-015` | Rankings | Compute offline local leagues/rankings across local profiles using a transparent, deterministic scoring and tie-breaker model. | Confirmed | [[LOCAL_LEAGUE_AND_RANKINGS]] |
| `FR-016` | Smart Import | Import user workout/nutrition plans from local files (potential formats: PDF, DOCX, TXT, CSV, XLSX, JPG, PNG) purely on-device. | Confirmed | [[SMART_IMPORT]] |
| `FR-017` | Smart Import | Convert extracted data into editable drafts, highlight uncertain/conflicting values, and require user approval before saving. | Confirmed | [[SMART_IMPORT]] |
| `FR-018` | Analytics | Provide daily, weekly, and monthly views separately for nutrition, hydration, workout, sleep, and combined overview. | Confirmed | [[ANALYTICS_AND_REPORTS]] |
| `FR-019` | Reports | Generate local PDF and CSV exports and allow optional, user-initiated native sharing. | Confirmed | [[ANALYTICS_AND_REPORTS]] |
| `FR-020` | Backup | Create and restore encrypted local backups without requiring a cloud account. | Confirmed | [[BACKUP_AND_RESTORE]] |
| `FR-021` | Characters | Display original anime-inspired motivational characters and supportive messages. | Confirmed | [[MOTIVATIONAL_CHARACTERS]] |
| `FR-022` | Widgets | Support home-screen widgets for at-a-glance status and quick actions (platform capabilities permitting). | Proposed | [[HOME_SCREEN_WIDGETS]] |
| `FR-023` | Notifications | Schedule customizable local reminders (hydration, workouts, reflection, etc.) with user control and quiet hours. | Confirmed | [[NOTIFICATIONS]] |
| `FR-024` | Theme | Support dark and light themes with accessible contrast and scalable typography. | Confirmed | [[THEME_SYSTEM]] |

## Related Documents

- [[NON_FUNCTIONAL_REQUIREMENTS]]
- [[FEATURE_REQUIREMENTS]]
- [[USER_JOURNEYS]]
- [[TESTING_STRATEGY]]

## Open Questions

- Should `FR-004` (PIN/biometric profile lock) protect individual profiles, the whole app, or both?
- Which exact food database/seed approach will power offline nutrition lookup without cloud calls (see [[OPEN_TECHNICAL_DECISIONS]])?
