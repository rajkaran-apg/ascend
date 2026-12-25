---
title: Product Overview
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - overview
---

# Product Overview

## Purpose

Provides a single high-level map of what ASCEND includes, how its core pillars fit together, and what makes the product distinct.

## Product Summary

**ASCEND** (*Eat with discipline. Train with purpose. Become unstoppable.*) is a premium, offline-first personal fitness and self-improvement application planned for Android and iOS. Core functionality runs fully on-device without mandatory accounts, cloud backends, online AI services, advertising, or third-party analytics SDKs.

## The 12 Core Pillars

| # | Pillar | Summary | Feature Spec |
| :--- | :--- | :--- | :--- |
| 1 | **Nutrition & Meal Tracking** | Plan meals separately from actual intake; edit quantities and recalculate historical reports | [[NUTRITION]] |
| 2 | **Hydration & Reminders** | Customizable water goals and local reminders without rewarding excessive intake | [[HYDRATION]] |
| 3 | **Workouts** | Plan, log, edit, and analyze exercises, sets, reps, weights, durations, rest, and notes | [[WORKOUTS]] |
| 4 | **Sleep & Recovery** | Log sleep duration and subjective recovery without claiming unvalidated sleep-stage sensing | [[SLEEP_AND_RECOVERY]] |
| 5 | **Daily Reflection** | Private on-device journaling for mindset, consistency, and daily review | [[DAILY_REFLECTION]] |
| 6 | **Discipline Calendar** | Visual calendar tying daily habits, workouts, and planned rest days together | [[DISCIPLINE_CALENDAR]] |
| 7 | **Achievements & Milestones** | Balanced milestones celebrating consistency and recovery-friendly habits | [[ACHIEVEMENTS]] |
| 8 | **Local Profiles & Rankings** | Offline multi-profile support with transparent, deterministic local leagues | [[LOCAL_LEAGUE_AND_RANKINGS]], [[MULTIPLE_PROFILES]] |
| 9 | **Smart Plan Import** | On-device parsing of local plan files into editable review drafts | [[SMART_IMPORT]] |
| 10 | **Analytics & Reports** | Daily, weekly, and monthly views plus local PDF and CSV exports | [[ANALYTICS_AND_REPORTS]] |
| 11 | **Motivational Characters** | Original anime-inspired companions and motivational content | [[MOTIVATIONAL_CHARACTERS]] |
| 12 | **Home-Screen Widgets** | Quick at-a-glance status and actions on Android and iOS home screens | [[HOME_SCREEN_WIDGETS]] |

*Supporting cross-cutting capability:* customizable local notifications ([[NOTIFICATIONS]]).

## Confirmed vs. Proposed

- **Confirmed:** Offline-first operation, on-device storage by default, no mandatory email/phone registration, no mandatory cloud AI, no ads/analytics SDKs by default, original character IP, dark/light themes, broad 12–65 accessibility.
- **Proposed:** Flutter + Dart shared codebase, Riverpod, GoRouter, Drift/SQLite with maintained encryption, liquid-glass-inspired UI accents, optional PIN/biometric profile lock.

## Related Documents

- [[PROJECT_VISION]]
- [[PROJECT_SCOPE]]
- [[FEATURE_REQUIREMENTS]]
- [[TECHNOLOGY_STACK]]
- [[ASCEND_DASHBOARD]]

## Open Questions

- Which subset of the 12 pillars belongs in the very first release (MVP) versus subsequent phases?
- Should local league scoring compare profiles strictly on the same device, or also support optional user-initiated export/import challenges in the future?
