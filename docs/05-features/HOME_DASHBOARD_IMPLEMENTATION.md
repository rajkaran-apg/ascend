---
title: Home Dashboard Implementation (Step 15)
project: ASCEND
status: Implemented & Verified Locally (Uncommitted)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - dashboard
  - step-15
  - home
---

# Step 15 — Home Dashboard & Core Navigation Implementation

## 1. Purpose

Documents ASCEND's first real user-facing screen (`HomeDashboardScreen`, `S-13`), wired directly into the Step 14 responsive 5-tab `MainAppShell`, GoRouter route guards, Riverpod profile scoping, and Step 12 encrypted foundation repositories.

## 2. Architecture

- **Domain (`lib/features/home/domain/dashboard_models.dart`):**
  - `DashboardMetricState` (`available`, `restDay`, `noData`, `unavailable`)
  - `DashboardMetricProgress` (`fraction` strictly `null` unless genuinely calculable; capped to `[0.0, 1.0]`)
  - `HomeDashboardSnapshot`
  - `DashboardCalculator` (pure date keys, greetings, original ASCEND daily motivation messages, safe unit/sleep formatting, deterministic pillar & overall rules)
- **Data (`lib/features/home/data/drift_dashboard_repository.dart`):**
  - `DashboardRepository` / `DriftDashboardRepository` — aggregates real persisted rows via existing profile-scoped repositories (`ProfileManagementRepository`, `NutritionFoundationRepository`, `HydrationFoundationRepository`, `WorkoutFoundationRepository`, `WellbeingFoundationRepository`). Zero new database tables, zero direct SQL in widgets, zero fake seed records.
- **State (`lib/features/home/presentation/dashboard_providers.dart`):**
  - `dashboardClockProvider` (testable local clock)
  - `dashboardRepositoryProvider`
  - `homeDashboardProvider` (`retry: (_, _) => null` — fails fast offline; watches `activeProfileIdProvider` so switching or locking clears stale data immediately)
- **Presentation (`lib/features/home/presentation/`):**
  - `home_dashboard_screen.dart` — responsive single-column (`< 760dp`) and two-column (`>= 760dp`) dashboard with pull-to-refresh, loading view, offline-safe error view + retry, and first-time empty notice.
  - `widgets/dashboard_components.dart` — `WelcomeHeaderCard`, `DailyProgressOverviewCard` (selective subtle glass surface, no heavy runtime blur), `SmartImportBannerCard` (`ON-DEVICE`, honest scope note), `ActivityPillarCard`, `DisciplinePreviewCard`, `AchievementsPreviewCard`, `MotivationCard`.

## 3. Honest Progress Calculation Rules

| Pillar | Rule | Empty / Special Handling | Safety Guardrail |
| :--- | :--- | :--- | :--- |
| **Nutrition** | `consumed / (planned + consumed)` when planned meals exist | `noData` if 0 total; `unavailable` if consumed without planned meals | Never invents calorie `%` or rewards undereating |
| **Hydration** | `(totalMl / targetMl).clamp(0, 1)` when target > 0 and logs exist | `noData` if 0 logs; `unavailable` if target <= 0 | Capped at `100%`; shows neutral *"Above daily target"* note if >150% |
| **Workouts** | `completed / total` when workouts exist | `restDay` (`null` fraction) when planned rest day & 0 workouts; `noData` otherwise | Rest days excluded from penalty |
| **Consistency** | `completed / total` from Discipline Calendar | `restDay` (`null` fraction) on rest days; `unavailable` if not configured | Never penalizes planned rest days |
| **Overall** | Unweighted mean of pillars with calculable `fraction != null` | `restDay` or `unavailable` (*"Not enough data yet"*) when 0 calculable | Rest days & unconfigured pillars excluded from denominator |

## 4. Remaining Placeholders

- Smart Import file parsing & OCR (`/smart-import`)
- Full Nutrition logging (`/nutrition`), Hydration logging (`/hydration`), Workout sessions (`/workouts`), Sleep & Recovery (`/sleep-recovery`), Reflection journal (`/reflection`), Discipline Calendar (`/calendar`), Achievements engine (`/achievements`), Local League (`/league`), PDF/CSV Reports (`/reports`), and full Settings/Backup UI (`/settings`).

## 5. Related Documents

- [[STEP_14_APP_INTEGRATION]]
- [[NAVIGATION_ARCHITECTURE]]
- [[MILESTONE_TRACKER]]
- [[PROJECT_STATUS]]
