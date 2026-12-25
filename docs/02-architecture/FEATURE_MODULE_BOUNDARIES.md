---
title: Feature Module Boundaries
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Feature Module Boundaries

## Purpose

Defines clear ownership, domain concepts, dependencies, cross-feature contracts, offline behavior, and testing expectations for all **16** ASCEND feature modules. No feature may directly query another feature's internal tables or import another feature's `data/` layer.

## Cross-Feature Communication Pattern

- **Shared read projections (`shared/repositories/`):** Lightweight read-only interfaces expose summary records needed by `home`, `discipline_calendar`, `achievements`, `league`, and `reports`.
- **Recalculation notifications (`shared/services/`):** When a write mutates historical nutrition, hydration, workout, sleep, or reflection data, an explicit local domain event / Riverpod invalidation refreshes dependent read models and widget snapshots.
- **Profile context (`shared/providers/`):** Single authoritative `activeProfileId` provider scopes every user-owned module.

## Module Boundary Specifications (16 Features)

| # | Feature (Folder) | Core Responsibility | Domain Concepts & Data Owned | Allowed Dependencies | Interactions (via interfaces) | Key Required Tests | Offline Behavior |
| :- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | **Onboarding** (`onboarding`) | First-launch privacy promise, disclaimer ack, initial profile kickoff | Onboarding completion flag, disclaimer version ack | `core`, `shared`, `profiles` (create contract) | Navigates into profile creation & `home` | Widget + flow tests, disclaimer gate | 100% offline |
| 2 | **Multiple Profiles** (`profiles`) | Create/edit/switch/delete local profiles, optional lock, league opt-in | `Profile`, `ProfilePreferences`, `ProfileSecuritySettings` | `core` (security/DB/notifs), `shared` | Triggers workspace cleanup & cache invalidation across modules on switch/delete | Isolation, switch reset, PIN verify, cascade delete | 100% offline |
| 3 | **Home Dashboard** (`home`) | Today's calm glanceable hub + quick-log entry points | Read-only dashboard composition model (no raw tables owned) | `shared` summary interfaces, character greeting contract | Reads daily summaries from nutrition, hydration, workouts, sleep, calendar, streak | Widget (dark/light/scaling), empty/populated states | 100% offline |
| 4 | **Smart Import** (`smart_import`) | Local untrusted-file parsing → editable drafts → user approval | `ImportJob`, `ImportedDocument` (metadata only), `ImportReviewItem`, `ImportApprovalRecord` | `core` (file_system, security, isolates), target plan-writer contracts | Writes approved drafts into `nutrition` / `workouts` via atomic domain contracts | Malformed/zip-bomb files, uncertainty flags, zero silent invention, cancel cleanup | 100% offline (bundled OCR if Tier 3) |
| 5 | **Nutrition** (`nutrition`) | Food catalog (seed+custom), meal plans vs. consumed logs, edits | `Food`, `FoodServing`, `MealPlan`, `PlannedMealItem`, `ConsumedMealItem` | `core`, `shared` | Publishes daily nutrition changes to `reports`, `calendar`, `achievements`, `league` | Planned vs. actual separation, unknown macros, unit math, historical edit recalc | 100% offline |
| 6 | **Hydration** (`hydration`) | Daily water target, logs, safe capping, reminder config | `HydrationGoal`, `HydrationEntry`, `HydrationReminderSettings` | `core` (notifications), `shared` | Triggers `notifications` rescheduling, widget snapshot, & summary invalidation | Cap prevents excess reward, quiet hours, historical edits | 100% offline |
| 7 | **Workouts** (`workouts`) | Exercise catalog, templates, live sessions, rest timer, local rules | `Exercise`, `WorkoutPlan`, `WorkoutSession`, `WorkoutExercise`, `WorkoutSet` | `core` (notifications for timer), `shared` | Consumes optional recovery hint from `sleep_recovery`; feeds `calendar`, `reports`, `achievements`, `league` | Active session crash-recovery draft, kg/lb round-trip, rules determinism, historical edits | 100% offline |
| 8 | **Sleep & Recovery** (`sleep_recovery`) | Manual sleep duration, subjective recovery scale, notes | `SleepRecord`, `RecoveryRecord` | `core`, `shared` | Provides read-only recovery context to `workouts`, `calendar`, `reports` | Overnight midnight math, DST, no false sleep-stage labels | 100% offline |
| 9 | **Daily Reflection** (`reflection`) | Private per-profile journal & optional prompts | `DailyReflection`, `ReflectionPrompt` | `core` (notifications), `shared` | **Never** exposes text to `league`/widgets; optional indicator only to `calendar`; excluded from default exports | Privacy isolation, edit/delete, search offline | 100% offline |
| 10 | **Discipline Calendar** (`discipline_calendar`) | Calendar grid, rest-day designation, transparent streak status | `RestDayConfiguration` (plus derived day-status view from pillar summaries) | `shared` read interfaces | Reads nutrition/hydration/workout/sleep/reflection existence flags; feeds `achievements` & `league` | Rest day preserves streak, non-color labels, historical edit updates | 100% offline |
| 11 | **Achievements** (`achievements`) | Evaluate and record healthy consistency milestones | `AchievementDefinition` (seed), `ProfileAchievement` | `shared` read interfaces | Reacts to domain recalculations; notifies character unlock cue | Criteria accuracy, zero harmful badges, rest-day friendly | 100% offline |
| 12 | **Local Leagues & Rankings** (`league`) | Offline multi-profile/self-benchmark rankings w/ deterministic tie-breakers | `LocalLeague`, `ScoreRecord`, `RankingSnapshot` | `shared` read interfaces (opted-in non-sensitive metrics only) | Reads opted-in profile aliases & capped pillar adherence; **never** reads reflections/weights | Determinism, exact tie-breakers, safe caps, local-only labeling | 100% offline |
| 13 | **Analytics & Reports** (`reports`) | Daily/weekly/monthly pillar + combined views, PDF/CSV export, share | `ReportConfiguration`, `ExportHistory` (optional metadata) | `core` (pdf/printing/csv/share), `shared` read interfaces | Aggregates read-only snapshots from nutrition, hydration, workouts, sleep | Historical recalc accuracy, missing vs. `0`, CSV injection escaping, reflection exclusion default | 100% offline (user-initiated share) |
| 14 | **Home-Screen Widgets** (`widgets`) | Push minimal non-sensitive snapshots to Android/iOS widgets | Snapshot serializer & widget-profile binding settings | `core` (platform bridge), `shared` read summaries | Reacts to hydration/workout/streak updates; masks data when profile locked | Minimal payload, lock-screen masking, profile delete cleanup | Offline display; OS-controlled refresh |
| 15 | **Notifications** (`notifications` — via `core/notifications` + settings UI) | Manage customizable local reminders & quiet hours across pillars | Central schedule registry linking `profile_id` + category → OS notification IDs | `core` (OS plugin, permissions) | Invoked by `hydration`, `workouts`, `reflection`, `sleep_recovery`, `profiles` (cleanup) | Permission denial, quiet hours, reboot reschedule, delete cleanup | 100% local OS scheduler |
| 16 | **Settings** (`settings`) | Theme, units, privacy/lock, backup/restore trigger, character mode, legal docs | App-wide & profile preferences via `core`/`profiles` | `core` (security/backup/files), `profiles`, `shared` | Triggers encrypted backup/restore, theme changes, OSS license viewer, data delete | Theme switch, backup UI guards, destructive confirmations | 100% offline |

> **Skeleton Note:** `notifications` currently lives under `app/mobile/lib/core/notifications/` (infrastructure), with reminder configuration screens exposed via `settings/` and respective feature sheets. `motivational_characters` assets/dialogue live as a lightweight shared presentation helper + `assets/characters/` (can be promoted to a feature module later if interactive character flows grow).

## Related Documents

- [[APPLICATION_ARCHITECTURE]]
- [[DEPENDENCY_RULES]]
- [[PROFILE_DATA_ISOLATION]]
- [[PROPOSED_ENTITY_RELATIONSHIPS]]
