---
title: Step 14 — Application Architecture, State Management & Navigation Integration
project: ASCEND
status: Implemented & Verified Locally (Uncommitted)
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - architecture
  - step-14
  - riverpod
  - gorouter
---

# Step 14 — Application Architecture, State Management & Navigation Integration

## 1. Purpose

Documents how ASCEND's existing foundations (Step 12 encrypted DB + key manager, Step 13 multi-profile + `Argon2id` isolate PIN + biometrics, Step 13.5 startup recovery & release safety) are integrated into one deterministic, profile-aware Flutter application shell **without implementing feature logic**.

## 2. Deterministic Bootstrap Sequence (`lib/app/bootstrap/app_bootstrap.dart`)

1. `WidgetsFlutterBinding.ensureInitialized()`
2. Privacy-safe global error handlers (`FlutterError.onError`, `PlatformDispatcher.instance.onError`)
3. Read `appConfigProvider` & emit safe startup log
4. Create `ProviderContainer` with Riverpod DI
5. Run `initializeDatabaseFoundation(container)`:
   - Resolve `secureKeyStoreProvider` → `databaseKeyManagerProvider`
   - Open encrypted `AppDatabase` (`sqlite3mc`, `chacha20`, `PRAGMA foreign_keys = ON`, `WAL`, `retry: null`)
   - Verify `checkHealth()` (cipher, `sqlite3mc_version()`, `FTS5`, FK violations)
   - Fail closed on any error — zero plaintext fallback, zero overwrite, zero key/path logging
6. On `DatabaseInitSuccess` **only**, hydrate `profileSessionProvider` & evaluate lock state (locked profiles keep `activeProfileIdProvider == null`)
7. Restore `ThemeMode` & `Locale` reactively from `activeProfilePreferencesProvider` **strictly for the unlocked active profile**
8. Render `UncontrolledProviderScope` → `AscendApp` → `GoRouter`

## 3. Core Riverpod Providers (`lib/app/state/app_state.dart`)

| Provider | Responsibility |
| :--- | :--- |
| `appConfigProvider` | Non-secret app identity, version, supported locales (`en`, `hi`) |
| `secureKeyStoreProvider` / `databaseKeyManagerProvider` | Platform Keystore/Keychain (`resetOnError: false`) & 256-bit DEK lifecycle |
| `appDatabaseProvider` | Encrypted `AppDatabase` (`retry: (_, _) => null`; disposed on teardown) |
| `databaseStartupStateProvider` | Explicit `DatabaseInitLoading` / `DatabaseInitSuccess` / `DatabaseInitError` + safe `retry()` |
| `profileSessionProvider` | Local profiles, active summary, lock flag, monotonic switch token |
| `activeProfileIdProvider` | Scoped active profile ID boundary (`null` whenever locked/unselected) |
| `profileScopeContextProvider` | Monotonic scope epoch bumping on every active-profile change (invalidation proof) |
| `activeProfilePreferencesProvider` | Loads `profile_settings` strictly for unlocked active profile (`null` while locked) |
| `appThemeModeProvider` | `ThemeMode` restored from active profile (fallback: `ThemeMode.system`) |
| `appLocaleProvider` | `Locale` restored from active profile (fallback: `Locale('en')`) |
| `appLifecycleStateProvider` | Tracks `AppLifecycleState` observed by `AscendApp` |
| `appGateStateProvider` | Authoritative `AppGateState` computed via pure `resolveAppGateState(...)` |
| `appRouterProvider` | Single `GoRouter` refreshed reactively via `refreshListenable` |

## 4. Explicit `AppGateState` States

`initializing`, `initializationFailed`, `noProfiles`, `profileSelectionRequired`, `profileSelected`, `profileLocked`, `profileUnlocked`, `profileSwitching`, `profileUnavailable`, `appReady`.

- `profileLocked` keeps `activeProfileIdProvider == null` and never leaks theme/locale preferences or shell routes.
- `initializationFailed` always routes to `/startup-error`.
- `noProfiles` routes to `/profiles` (with `/onboarding` placeholder and `/profiles/create` allowed).

## 5. GoRouter Hierarchy & Route Guards (`lib/app/routing/app_router.dart`)

- **Startup & Profile (Root Navigator):** `/startup`, `/startup-error`, `/onboarding` *(placeholder)*, `/profiles`, `/profiles/create`, `/profiles/:id/edit`, `/profiles/:id/pin-setup`, `/profiles/:id/unlock`, `/profiles/:id/delete`
- **Main Shell (`StatefulShellRoute.indexedStack`, 5 tabs):**
  - Tab 0: `/home` *(placeholder)*
  - Tab 1: `/track` hub → `/nutrition`, `/hydration`, `/workouts`, `/sleep-recovery`, `/reflection` *(all placeholders)*
  - Tab 2: `/calendar` *(placeholder)*
  - Tab 3: `/insights` hub → `/achievements`, `/league` (`LOCAL`), `/reports` *(all placeholders)*
  - Tab 4: `/more` hub → `/smart-import`, `/settings`, `/profiles` *(Smart Import & Settings are placeholders)*
- **Guard (`resolveAppRedirect`):** Pure, loop-safe function blocking shell routes AND protected profile mutation routes (`/edit`, `/pin-setup`, `/delete`) for both the active locked profile and any other `securityEnabled` profile. Route guards protect UI navigation only; real data isolation stays in encrypted SQLite + scoped repositories.

## 6. Responsive Main Shell (`lib/app/shell/main_app_shell.dart`)

- `< 600dp`: Material 3 bottom `NavigationBar`
- `>= 600dp`: `NavigationRail`
- Top `AppBar`: ASCEND brand header, **Lock profile** button (when `securityEnabled`), **Settings** button, active-profile avatar chip linking to `/profiles`.
- All 12 feature destinations render `PlaceholderDestinationScreen` clearly labeled *"Placeholder — not yet implemented"*.

## 7. Lifecycle, Security & Localization Notes

- `AscendApp` (`WidgetsBindingObserver`) updates `appLifecycleStateProvider` and calls `lockIfProtected()` on `paused`, `hidden`, and `detached`.
- Full translated ARB string tables & `flutter_localizations` are **not** bundled yet; UI copy stays English while `localeCode` persists and restores end-to-end via `appLocaleProvider`.
- iOS runtime/Xcode builds remain **`NOT TESTED`** (Windows host).

## 8. Related Documents

- [[NAVIGATION_ARCHITECTURE]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
- [[ADR-002-riverpod-state-management]]
- [[ADR-003-gorouter-navigation]]
- [[MILESTONE_TRACKER]]
- [[PROJECT_STATUS]]
