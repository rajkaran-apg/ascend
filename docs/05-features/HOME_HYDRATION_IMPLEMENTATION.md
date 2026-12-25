---
title: Hydration Tracking & Smart Reminder Implementation (Step 16)
project: ASCEND
status: Implemented & Verified Locally (Uncommitted)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - hydration
  - notifications
  - step-16
---

# Step 16 — Hydration Tracking & Smart Reminder System

## 1. Purpose

Documents ASCEND's offline-first Hydration tracking feature, encrypted schema `v2` forward migration, historical effective-date goals, weekly/monthly summaries, Home Dashboard quick-add sync, and local reminder architecture.

## 2. Database Schema `v2` Migration (`app_tables.dart`, `app_database.dart`)

- Bumped `kAscendSchemaVersion` from `1` → `2` and regenerated `app_database.g.dart` via `build_runner`.
- Added 2 normalized, `profile_id`-scoped tables (`ON DELETE CASCADE`):
  1. `hydration_goal_history` (`id`, `profile_id`, `effective_from_date_key`, `target_ml CHECK > 0`, `created_at`; unique index on `(profile_id, effective_from_date_key)`)
  2. `hydration_reminder_settings` (`profile_id` PK, `enabled`, `start_minute`, `end_minute`, `frequency_minutes CHECK 30..480`, `weekdays_mask CHECK 0..127`, `quiet_hours_start_min`, `quiet_hours_end_min`, `last_timezone_offset_min`, `updated_at`)
- Wired `AppDatabase.migration.onUpgrade` (`v1 → v2`) to create both tables, backfill initial effective-date goal rows from `profile_settings.daily_hydration_target_ml` + `profiles.created_at`, and enforce `PRAGMA foreign_key_check;`. Zero dropped tables or destructive fallbacks.

## 3. Clean Architecture Files

- **Core Notifications (`lib/core/notifications/local_notification_gateway.dart`):**
  - `LocalNotificationGateway` interface (`getPermissionStatus`, `requestPermission`, `replaceProfileSchedule`, `cancelProfileSchedule`, `pendingForProfile`, `supportsNativeDelivery`).
  - Default `InMemoryLocalNotificationGateway` honestly reports `supportsNativeDelivery = false` until a native OS plugin (`flutter_local_notifications`) is approved & device-verified.
- **Domain (`lib/features/hydration/domain/`):**
  - `hydration_models.dart` — immutable entry/goal/reminder/snapshot/period models, `HydrationCalculator` (validation `10–3000 ml` entry / `500–6000 ml` goal, gentle notices `<1200` or `>4500`, historical goal resolution, missing-data vs logged-day separation), and `HydrationReminderPlanner` (quiet hours w/ overnight wrap, weekday bitmask, goal-reached suppression, deterministic profile ID buckets, timezone-offset shift detection, iOS `64`-pending cap).
  - `hydration_repository.dart` — repository contract.
- **Data (`lib/features/hydration/data/drift_hydration_repository.dart`):**
  - Reuses `HydrationFoundationRepository` & `ProfileRepository`; transactional atomic goal updates (`hydration_goal_history` + `profile_settings`); strict `profile_id` scoping on every query/update/delete.
- **State (`lib/features/hydration/presentation/hydration_providers.dart`):**
  - `localNotificationGatewayProvider`, `hydrationRepositoryProvider`, `hydrationSelectedDateProvider`, `hydrationDayProvider`, `hydrationPeriodSummaryProvider` (`7`/`30` days), `hydrationReminderConfigProvider`, `hydrationControllerProvider` (invalidates Hydration + Home Dashboard + active preferences immediately after every mutation).
- **UI (`lib/features/hydration/presentation/`):**
  - `hydration_screen.dart` (`Today` · `History` · `Goals & Alerts` tabs, selective glass hero card, quick-add presets `+150`..`+500 ml` / `oz`, date switcher, edit/delete logs, 7d/30d rollup, non-medical goal disclaimer, quiet-hours & weekday chips, permission-denied banner, honest native-delivery status note).
  - `widgets/hydration_sheets.dart` (accessible modal sheet for custom add/edit with unit selector, local time picker, note, and validation).

## 4. Home Dashboard & Profile Integration

- Wired `/hydration` in `app_router.dart` directly to `HydrationScreen`.
- Added quick `+250 ml` (`oz`-aware) button on the Home Dashboard's Hydration card; `DriftDashboardRepository` reads today's effective goal via `HydrationRepository.getEffectiveGoalMl(...)`.
- `ProfileSessionNotifier.deleteProfile(...)` cancels the deleted profile's reminder schedule via `localNotificationGatewayProvider.cancelProfileSchedule(profileId)`.

## 5. Honest Limitations & Safety Notes

- **Native OS Background Notifications:** NOT yet wired to `flutter_local_notifications` (requires dependency approval, Android core library desugaring + `POST_NOTIFICATIONS` + boot receiver, and iOS `UNUserNotificationCenter` Xcode verification). No false delivery claims are made.
- **Health & Safety:** Hydration needs vary by individual, activity, climate, and health circumstances. ASCEND never automatically raises goals for exercise, never rewards drinking past `100%`, never uses shame-based reminder copy, and displays a neutral note above `150%` of the configured goal.
- **iOS (`NOT TESTED`):** All Xcode/Keychain/notification checks require macOS/Xcode.

## 6. Related Documents

- [[HYDRATION]]
- [[NOTIFICATIONS]]
- [[HOME_DASHBOARD_IMPLEMENTATION]]
- [[MILESTONE_TRACKER]]
- [[KNOWN_ISSUES]]
