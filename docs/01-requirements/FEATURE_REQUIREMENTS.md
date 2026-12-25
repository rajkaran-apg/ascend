---
title: Feature Requirements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - requirements
---

# Feature Requirements

## Purpose

Provides a concise summary matrix linking each ASCEND feature area to its detailed specification in `docs/05-features/`, its proposed phase, and its key acceptance rules.

## Feature Matrix

| Feature | Priority (Proposed) | Detailed Spec | Key Non-Negotiable Rule |
| :--- | :--- | :--- | :--- |
| **Multiple Profiles** | Core (P0) | [[MULTIPLE_PROFILES]] | No email/phone; logical isolation; clean deletion |
| **Nutrition** | Core (P0) | [[NUTRITION]] | Separate planned vs. actual; historical edits recalculate reports |
| **Hydration** | Core (P0) | [[HYDRATION]] | Customizable goals; never reward excessive water intake |
| **Workouts** | Core (P0) | [[WORKOUTS]] | Full session logging + historical edits + transparent local rules |
| **Discipline Calendar** | Core (P0) | [[DISCIPLINE_CALENDAR]] | Rest days are never treated as failures |
| **Notifications** | Core (P0) | [[NOTIFICATIONS]] | Local only; customizable quiet hours and opt-out |
| **Analytics & Reports** | Core (P0) | [[ANALYTICS_AND_REPORTS]] | Daily/weekly/monthly; separate + combined; local PDF/CSV |
| **Sleep & Recovery** | High (P1) | [[SLEEP_AND_RECOVERY]] | Duration + subjective recovery; no false sleep-stage claims |
| **Daily Reflection** | High (P1) | [[DAILY_REFLECTION]] | Private per-profile journal; excluded from rankings |
| **Achievements** | High (P1) | [[ACHIEVEMENTS]] | Healthy milestones only; never reward extremes |
| **Local League & Rankings** | Medium (P1/P2) | [[LOCAL_LEAGUE_AND_RANKINGS]] | Offline-only clearly labeled; deterministic tie-breakers |
| **Smart Import** | Medium (P1/P2) | [[SMART_IMPORT]] | Local-only parsing; editable drafts; highlight uncertainty; zero silent invention |
| **Motivational Characters** | Medium (P1/P2) | [[MOTIVATIONAL_CHARACTERS]] | 100% original ASCEND IP; no unlicensed anime references |
| **Home-Screen Widgets** | Enhancement (P2) | [[HOME_SCREEN_WIDGETS]] | Safe data exposure on lock/home screen; battery-friendly refresh |

*Priority labels (`P0`, `P1`, `P2`) are **proposed** planning tiers and are not yet approved.*

## Cross-Feature Requirements

- Every feature works completely offline (see [[OFFLINE_FIRST_ARCHITECTURE]]).
- Every user-owned feature respects active `profile_id` isolation (see [[PROFILE_DATA_ISOLATION]]).
- Every feature honors dark/light themes and accessibility requirements (see [[THEME_SYSTEM]], [[ACCESSIBILITY_REQUIREMENTS]]).
- Every feature documents empty states, error states, and safe data-edit behavior before implementation.

## Related Documents

- [[FUNCTIONAL_REQUIREMENTS]]
- [[PROJECT_SCOPE]]
- [[FEATURE_INDEX]]
- [[Project/local projects/ASCEND App/docs/10-development-log/DEVELOPMENT_ROADMAP|Development Roadmap]]

## Open Questions

- Which `P1` features should be promoted to `P0` based on core differentiation (for example, Smart Import CSV/TXT or Motivational Characters)?
- What minimum food and exercise catalogs should ship offline on first install?
