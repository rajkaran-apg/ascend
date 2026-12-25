---
title: "ADR-002: Riverpod for State Management"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-002: Riverpod for State Management

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-002` |
| **Status** | **Accepted (Implemented — Step 14)** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval |
| **Related Docs** | [[STATE_MANAGEMENT_ARCHITECTURE]], [[TECHNOLOGY_STACK]], [[PROFILE_DATA_ISOLATION]] |

## Context

ASCEND needs predictable state management supporting reactive local DB streams, clean dependency injection, test overrides, async state handling, and automatic cache invalidation when switching local profiles.

## Requirements

- Zero global mutable state.
- Clean profile-scoped invalidation on switch/delete.
- First-class `loading` / `data` / `error` handling.
- Easy unit testing without launching full UI.
- Permissive license & active maintenance.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`flutter_riverpod` (`3.5.0+`, MIT)** | Compile-safe DI, auto-dispose, native stream/async composition, excellent test overrides | API evolution across v2→v3; optional codegen learning curve |
| **`flutter_bloc` (MIT)** | Explicit event/state traces | Higher boilerplate for reactive local DB streams & DI (often needs `get_it`) |
| **`provider` (MIT)** | Simple & classic | Harder compile-time safety, weaker auto-dispose & multi-provider composition |

## Evaluation Criteria

Profile-isolation ergonomics, testability, maintenance (`pub.dev` verified `3.5.0+`, MIT), offline support, and boilerplate balance.

## Decision

**Proposed:** Adopt **`flutter_riverpod`** (MIT) without forcing codegen unless the team prefers `riverpod_annotation` — lock exact style & major version at Step 5.

## Consequences

- **Positive:** Watching `activeProfileIdProvider` gives automatic profile-switch cleanup; clean `ProviderContainer` testing.
- **Negative / Trade-offs:** Must standardize team conventions so v2/v3 patterns aren't mixed.

## Risks

- Major-version API mismatches with outdated tutorials (mitigated by pinning version & rules).

## Open Questions

- Approve `flutter_riverpod` `3.x` vs. `2.x`?
- Prefer manual provider declarations or `riverpod_generator` codegen?

## References

- https://pub.dev/packages/flutter_riverpod
- `docs/02-architecture/STATE_MANAGEMENT_ARCHITECTURE.md`
