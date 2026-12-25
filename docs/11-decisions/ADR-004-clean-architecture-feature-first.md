---
title: "ADR-004: Clean Architecture with Feature-First Organization"
project: ASCEND
status: Accepted
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-004: Clean Architecture with Feature-First Organization

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-004` |
| **Status** | **Accepted** |
| **Date** | `2026-12-25` |
| **Deciders** | Project Owner / Principal Software Architect |
| **Related Docs** | [[APPLICATION_ARCHITECTURE]], [[FEATURE_MODULE_BOUNDARIES]], [[DEPENDENCY_RULES]] |

## Context

ASCEND spans 12+ interconnected product pillars (nutrition, hydration, workouts, sleep, reflection, calendar, achievements, local leagues, Smart Import, analytics, widgets, notifications) where domain correctness, profile isolation, and testability are critical.

## Requirements

- Clear separation between pure business rules, persistence, platform APIs, and UI.
- High unit-testability of calculations, tie-breakers, and Smart Import rules.
- Maintainable growth without circular dependencies.
- Alignment with Step 1 `app/mobile/lib/{app,core,features,shared}/` skeleton.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Pragmatic Clean Architecture + Feature-First** | High isolation, pure-Dart domain tests, clear ownership per pillar | Slightly more files per complex feature |
| **Layer-First (`models/`, `screens/`, `services/`)** | Familiar in tiny apps | Quickly turns tangled across 15+ features |
| **Flat MVVM** | Less initial ceremony | Harder to stop widgets/DB/plugins from mixing |

## Evaluation Criteria

Modularity across 16 logical modules, pure-Dart domain testability, security-review clarity, and anti-boilerplate pragmatism.

## Decision

Adopt **Pragmatic Clean Architecture with feature-first organization** matching `app/mobile/lib/`. Avoid empty boilerplate layers or unnecessary 1:1 DTO duplication when direct row-to-entity mapping is clean.

## Consequences

- **Positive:** Domain rules stay pure and easy to test; feature boundaries stay explicit and reviewable.
- **Negative / Trade-offs:** Requires disciplined code review against `DEPENDENCY_RULES.md`.

## Risks

- Over-abstraction in small modules (mitigated by explicit pragmatic rule in `APPLICATION_ARCHITECTURE.md`).

## Open Questions

- Whether to add automated import-boundary lint scripts under `tools/quality_checks/` in Step 5+.

## References

- `docs/02-architecture/APPLICATION_ARCHITECTURE.md`
- `docs/02-architecture/DEPENDENCY_RULES.md`
