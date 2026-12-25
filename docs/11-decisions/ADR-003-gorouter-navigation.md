---
title: "ADR-003: GoRouter for Navigation"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-003: GoRouter for Navigation

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-003` |
| **Status** | **Accepted (Implemented — Step 14)** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval |
| **Related Docs** | [[NAVIGATION_ARCHITECTURE]], [[TECHNOLOGY_STACK]] |

## Context

ASCEND requires multi-tab navigation, full-screen distraction-free flows (active workout, Smart Import review), onboarding/profile/lock redirects, and safe deep linking from local notifications and home-screen widgets.

## Requirements

- Declarative redirect guards (onboarding, active profile, optional lock).
- Persistent tab state (`StatefulShellRoute`).
- Safe handling of deep links with zero PII in route paths.
- Android back & iOS swipe-back compatibility.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`go_router` (`18.2.0+`, BSD-3-Clause)** | Maintained by Flutter team, built-in `StatefulShellRoute`, clean redirect guards | String-based routes need discipline (or typed route helper) |
| **`auto_route` (MIT)** | Strong compile-time route typing | Extra build_runner codegen complexity |
| **Raw `Navigator 2.0`** | Zero dependency | High maintenance & boilerplate |

## Evaluation Criteria

First-party maintenance, redirect/guard ergonomics, shell routing, offline/deep-link behavior, and license (`BSD-3-Clause`).

## Decision

**Proposed:** Adopt **`go_router`** (BSD-3-Clause), disabling `debugLogDiagnostics` in release builds and passing only opaque IDs in route params.

## Consequences

- **Positive:** Standard, well-supported routing matching modern Flutter best practices.
- **Negative / Trade-offs:** Unsaved-form back interception requires careful `PopScope` testing on both platforms.

## Risks

- Deep-link interaction with locked profiles (mitigated by unlock-then-redirect guard).

## Open Questions

- Ratify `go_router` `18.x` compatibility with pinned Flutter stable at Step 5.
- Confirm final bottom-tab count (5 proposed vs. 4) during wireframing.

## References

- https://pub.dev/packages/go_router
- `docs/02-architecture/NAVIGATION_ARCHITECTURE.md`
