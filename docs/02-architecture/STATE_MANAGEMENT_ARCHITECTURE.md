---
title: State Management Architecture
project: ASCEND
status: Implemented (Step 14)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# State Management Architecture

## Purpose

Defines how **Riverpod** (`flutter_riverpod` — Proposed, `ADR-002`) organizes state, dependency injection, database streams, profile isolation, invalidation, and testing without global mutable state.

> **Step 14 Implementation:** Wired via `flutter_riverpod 3.5.0` inside `app/mobile/lib/app/state/app_state.dart` and `app/mobile/lib/app/bootstrap/app_bootstrap.dart` (incl. `appGateStateProvider`, `profileScopeContextProvider`, `activeProfilePreferencesProvider`, `appThemeModeProvider`, `appLocaleProvider`, `appLifecycleStateProvider`, and `retry: null` on `appDatabaseProvider`). See [[STEP_14_APP_INTEGRATION]].

## Core Principles

1. **No global mutable singletons:** All repositories, database connections, clock/timezone helpers, and services are provided via Riverpod providers for clean overrides in tests.
2. **Profile-scoped by construction:** Every user-data provider watches `activeProfileIdProvider`. When the active profile changes, Riverpod automatically disposes/re-evaluates all dependent providers — eliminating stale cross-profile data.
3. **Explicit async state (`AsyncValue`):** UI handles `loading`, `error` (mapped to `AppFailure`), `data` (checking empty list/null cleanly for **empty** states), and mutation submission states explicitly.
4. **Domain logic outside notifiers:** Notifiers coordinate validation, call domain use cases, and update UI state; pure calculation logic stays in `domain/`.

## Provider Organization & Naming Conventions

| Kind | Location | Naming Pattern | Example |
| :--- | :--- | :--- | :--- |
| **Core infra & services** | `shared/providers/` or `core/` wiring | `<thing>Provider` | `appDatabaseProvider`, `clockProvider`, `keyManagerProvider` |
| **Active session state** | `shared/providers/` | `active<Thing>Provider` | `activeProfileIdProvider`, `activeProfileLockedProvider` |
| **Repository contracts** | Feature `presentation/providers/` or `shared/providers/` | `<feature>RepositoryProvider` | `nutritionRepositoryProvider` |
| **Reactive DB streams** | Feature `presentation/providers/` | `<noun>StreamProvider` / `<noun>ForDateProvider` | `dailyNutritionStreamProvider(dateKey)` |
| **Screen/form controllers** | Feature `presentation/controllers/` | `<Screen/Action>ControllerProvider` | `logMealControllerProvider`, `smartImportReviewControllerProvider` |
| **Derived read models** | Feature or `shared/providers/` | `<summary>Provider` | `disciplineMonthProvider(yearMonth)`, `localLeagueStandingsProvider` |

## Lifecycle & Auto-Disposal Rules

- **Auto-dispose by default** for screen-level controllers, transient forms, Smart Import review drafts, search filters, and detail streams so memory stays bounded.
- **Keep-alive (`keepAlive`) selectively** only for core app infrastructure (`appDatabaseProvider`, notification scheduler, theme mode, `activeProfileIdProvider`).
- **Active workout session resilience:** Persist active workout sets incrementally to the DB/draft table rather than relying only on RAM provider state, so OS background kills never lose sets.

## Historical Edit Invalidation Strategy

- Prefer Drift reactive `.watch()` streams for primary tables (automatic UI update on any insert/update/delete!).
- For derived cross-pillar aggregates (weekly/monthly reports, achievements, Local League, widget snapshot), route mutations through a thin `DataChangeNotifier` / version counter provider (`dataRevisionProvider` scoped by `profile_id` + affected `pillar` + `dateKey`) or reactive combined streams so recalculation is guaranteed and deterministic.

## Form State & Validation

- Keep ephemeral form state (text inputs, dirty flag, inline field errors) local to a screen-scoped `Notifier` or Flutter `Form` controller.
- Run domain validation before persisting; preserve user input on `ValidationFailure` or `StorageFailure`.

## Testing Providers

- Use `ProviderContainer` with `overrides` (in-memory Drift DB, fake clock, stubbed notification/share adapters) to test controllers, streams, recalculation triggers, and profile-switch invalidation directly without launching the full widget tree.

## Related Documents

- [[APPLICATION_ARCHITECTURE]]
- [[LOCAL_DATA_FLOW]]
- [[PROFILE_DATA_ISOLATION]]
- [[DEPENDENCY_RULES]]
- [[ARCHITECTURE_TESTING_STRATEGY]]
