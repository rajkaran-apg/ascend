---
title: Dependency Rules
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

# Dependency Rules

## Purpose

Defines strict, enforceable import and dependency directions across ASCEND layers and feature modules so the codebase remains modular, testable, and free of circular dependencies.

## Permitted Layer Dependency Graph

```mermaid
flowchart TB
    App["app/ (bootstrap, routing, theme, config)"]
    Pres["features/*/presentation/"]
    Dom["features/*/domain/ (Pure Dart)"]
    Data["features/*/data/"]
    Shared["shared/ (components, contracts, providers, models)"]
    Core["core/ (DB, crypto, files, platform, errors, logging)"]

    App --> Pres
    App --> Shared
    App --> Core
    Pres --> Dom
    Pres --> Shared
    Data --> Dom
    Data --> Core
    Data --> Shared
    Shared --> Core
```

## Allowed vs. Forbidden Imports

| Source Layer | MAY Import | MUST NOT Import |
| :--- | :--- | :--- |
| **`features/<A>/domain/`** | Dart SDK, pure domain value objects in `shared/models/`, `core/errors/`, `core/helpers/` (pure Dart only) | Flutter (`package:flutter/*`), `drift`, `riverpod`, `go_router`, platform plugins, any `data/` or `presentation/` |
| **`features/<A>/data/`** | Own `domain/`, `core/` (DB, crypto, files, platform), `shared/models/`, `shared/repositories/` | Any `presentation/`, another feature's `data/` or private tables directly |
| **`features/<A>/presentation/`** | Own `domain/`, `shared/components/`, `shared/providers/`, `shared/models/`, Flutter, Riverpod, GoRouter | Own or another feature's `data/`, raw Drift DAOs/tables, direct crypto/file plugins |
| **`shared/components/`** | Flutter, `app/theme/`, pure `shared/models/` | Any feature module (`features/*`), `core/database/` |
| **`core/`** | Dart/Flutter/approved platform packages, `core/errors/`, `core/logging/` | Any `features/*` (core stays completely feature-agnostic) |
| **`app/`** | Everything needed for top-level composition root, routing, and theme bootstrap | Business logic inside widgets or routes |

## Cross-Feature Rules

1. **No direct `featureA/data/` → `featureB/data/` imports.**
2. **No direct `featureA/presentation/` → `featureB/data/` imports.**
3. **Cross-feature reads** go through read-only contracts defined in `shared/repositories/` (implemented by the owning feature's `data/` layer and wired via Riverpod DI in `app/` or `shared/`).
4. **Cross-feature writes** (e.g., Smart Import saving an approved meal plan or workout plan) go through an explicit domain command interface exposed by the target feature — never by inserting directly into another feature's table from `smart_import`.
5. **No circular dependencies:** If Feature A needs Feature B and Feature B needs Feature A, extract the shared contract/value object into `shared/` or invert the dependency via a domain interface.

## Enforcement Plan (Step 5+)

- Verify layer boundaries during code reviews (`.antigravity/workflows/code-review/SKILL.md`).
- Evaluate adding lightweight import-boundary checks in `tools/quality_checks/` or Dart analyzer/custom lints once `app/mobile/` is initialized.

## Related Documents

- [[APPLICATION_ARCHITECTURE]]
- [[FEATURE_MODULE_BOUNDARIES]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
- [[ERROR_HANDLING_ARCHITECTURE]]
