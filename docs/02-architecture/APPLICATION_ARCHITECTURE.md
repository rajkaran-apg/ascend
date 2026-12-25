---
title: Application Architecture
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

# Application Architecture

## Purpose

Defines ASCEND's **feature-first Clean Architecture** structure, layer responsibilities, and practical anti-over-engineering rules aligned with the Step 1 directory skeleton (`app/mobile/lib/`).

## Directory Layout

```text
app/mobile/lib/
├── app/
│   ├── bootstrap/      # Startup init: error guards, DB open, temp sweep, notification init
│   ├── config/         # Environment/build constants (zero secrets)
│   ├── localization/   # Locale setup & externalized UI strings (provisional)
│   ├── routing/        # GoRouter definitions, route names, profile/lock guards
│   └── theme/          # Semantic light/dark tokens, typography, liquid-glass fallbacks
├── core/
│   ├── constants/      # App-wide non-secret constants & safe limits
│   ├── database/       # Drift DB setup, sqlite3mc hook config, migrations, transaction helpers
│   ├── errors/         # Sealed AppFailure hierarchy & user-facing message mappers
│   ├── extensions/     # Small, pure Dart/Flutter extensions
│   ├── file_system/    # App-private sandbox paths, temp cleanup, safe file IO
│   ├── helpers/        # Date/local-day/timezone & unit-conversion helpers
│   ├── logging/        # Privacy-safe local diagnostic logger (redacted, no PII)
│   ├── notifications/  # flutter_local_notifications wrapper & quiet-hour planner
│   ├── permissions/    # Just-in-time permission wrapper & denial guidance
│   ├── platform/       # MethodChannel/plugin adapters (widgets, biometrics, share)
│   ├── security/       # Key manager (Keystore/Keychain), PIN verifier, backup crypto
│   └── utilities/      # Deterministic IDs, CSV sanitizer, validation utilities
├── features/
│   └── <feature>/      # 16 logical modules (see FEATURE_MODULE_BOUNDARIES.md)
│       ├── data/       # Repository impls, Drift DAOs/mappers, local sources, file parsers
│       ├── domain/     # Entities, value objects, repo contracts, use cases, pure rules
│       └── presentation/ # Screens, widgets, Riverpod controllers/notifiers, UI state
└── shared/
    ├── components/     # Reusable accessible UI primitives (cards, badges, states)
    ├── models/         # Cross-feature lightweight value objects / read projections
    ├── providers/      # Global app-level providers (active profile, theme, clock)
    ├── repositories/   # Shared read-only query contracts (e.g., cross-pillar day summary)
    ├── services/       # Cross-feature domain services (e.g., recalculation bus)
    └── validators/     # Reusable input/unit validators
```

> **Step 6 Initialized Foundation (`2026-12-25`):** Flutter `3.50.4` / Dart `3.14.4` is now initialized inside `app/mobile/` (`com.ascend.fitness`, version `0.1.0+1`) with only the minimal foundation files: `lib/main.dart`, `lib/app/bootstrap/{app_bootstrap,ascend_app}.dart`, `lib/app/config/app_config.dart`, `lib/app/routing/app_router.dart`, `lib/app/theme/{app_colors,app_theme,app_typography}.dart`, `lib/core/logging/app_logger.dart`, and temporary `lib/features/home/presentation/foundation_screen.dart`. Note: Flutter `3.50.4` uses decoupled `package:material_ui/material_ui.dart` (`material_ui: ^1.1.0`, locked `1.14.0`).

> **Note:** Step 1 created 15 feature folders under `app/mobile/lib/features/` (with `home` covering the dashboard and `league` covering local leagues). The 16 logical features listed in Step 4 map cleanly onto that skeleton — `home` = Home Dashboard, `profiles` = Multiple Profiles, `settings` = Settings, etc. — zero folder renaming needed until Step 5 if desired.

## Layer Responsibilities

### 1. Presentation Layer
- **Owns:** Screens, feature widgets, view state (`loading`, `empty`, `error`, `success`), Riverpod notifiers/controllers, form-level input formatting & error presentation, GoRouter navigation calls, accessibility semantics, dark/light theme usage.
- **Does NOT own:** SQL queries, raw file parsing, encryption, business scoring formulas, or direct plugin instantiation.

### 2. Domain Layer *(Pure Dart)*
- **Owns:** Business entities, value objects (e.g., canonical weight/volume, `LocalDateKey`), repository **contracts (interfaces)**, use cases, deterministic business rules (hydration safety cap, rest-day streak logic, Local League scoring/tie-breakers, workout rules-based suggestions, nutrition calculation preserving unknown values), and domain validation.
- **Does NOT import:** Flutter UI (`material.dart`), Drift/SQLite, Riverpod, GoRouter, or native platform plugins.

### 3. Data Layer
- **Owns:** Repository implementations, Drift table queries/DAOs, local data sources, DTOs/row-to-entity mappers, local file storage operations, Smart Import format extractors, PDF/CSV serialization.
- **Does NOT own:** Navigation, UI styling, snackbars, or duplicating domain business logic inside SQL strings unless needed for aggregate performance (and tested against domain rules).

### 4. Core Layer
- **Owns:** Database initialization/encryption/migrations, Keystore/Keychain key manager, backup AEAD/KDF engine, privacy-safe logger, typed `AppFailure` hierarchy, local notification scheduling, permission abstraction, app-private file system/cleanup, platform bridges (widgets, biometrics, share), shared utilities.

## Pragmatic Clean Architecture Rule (Avoid Boilerplate)

- **Do not duplicate models needlessly:** If a domain entity has an exact 1:1 shape with no conversion logic needed, map directly between the Drift row class and the domain entity — skip redundant DTO classes.
- **Use cases where logic exists:** Complex mutations (commit Smart Import draft, delete profile with cleanup, edit historical meal + recalculate, restore encrypted backup) deserve dedicated use cases. Trivial single-line preference reads may call a repository directly from a provider/controller.

## Related Documents

- [[FEATURE_MODULE_BOUNDARIES]]
- [[DEPENDENCY_RULES]]
- [[ERROR_HANDLING_ARCHITECTURE]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
- [[NAVIGATION_ARCHITECTURE]]
