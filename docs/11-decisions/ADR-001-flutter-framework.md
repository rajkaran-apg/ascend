---
title: "ADR-001: Flutter as Application Framework"
project: ASCEND
status: Accepted
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-001: Flutter as Application Framework

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-001` |
| **Status** | **Accepted** |
| **Date** | `2026-12-25` |
| **Deciders** | Project Owner / Principal Software Architect |
| **Related Docs** | [[TECHNOLOGY_STACK]], [[SYSTEM_ARCHITECTURE]], [[ANDROID_PLATFORM_ARCHITECTURE]], [[IOS_PLATFORM_ARCHITECTURE]] |

## Context

ASCEND requires a premium, polished, offline-first mobile app for **Android and iOS** supporting rich dark/light theming, subtle liquid-glass-inspired UI, charts, custom animations, accessible typography, and strong local persistence from a single maintainable codebase.

## Requirements

- Shared Android + iOS codebase.
- High rendering consistency for custom themes, dark/light parity, and charts.
- Full offline capability with zero mandatory runtime JS/web server.
- Permissive open-source licensing.
- Mature ecosystem for local DB, secure storage, notifications, PDF/CSV export, and file picking.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Flutter + Dart** | Single UI/logic codebase, strong custom rendering, BSD-3-Clause, great offline tooling | Larger base binary than bare native; iOS still needs macOS/Xcode |
| **React Native** | Large JS ecosystem | More bridge/upgrade churn; heavier reliance on native styling consistency for custom glass/charts |
| **Kotlin Multiplatform + Dual Native UI** | Shared logic + pure native widgets | Two separate UI implementations (Compose + SwiftUI) doubles design/UI maintenance |

## Evaluation Criteria

Cross-platform UI consistency, offline reliability, ecosystem maturity, maintainability for solo/small team, licensing, and alignment with Step 1 skeleton (`app/mobile/`).

## Decision

Adopt **Flutter and Dart** (managed via **Flutter Pub**, BSD-3-Clause) as ASCEND's application framework. Exact stable SDK versions will be pinned when Step 5 scaffolding begins.

## Consequences

- **Positive:** One shared UI & business-logic codebase, rapid iteration, strong widget/unit test harness (`flutter_test`).
- **Negative / Trade-offs:** Home-screen widgets and certain OS hooks still require small native Kotlin/Swift modules; iOS builds require macOS/Xcode.

## Risks

- Plugin maintenance drift across major Flutter releases (mitigated by minimal vetted dependencies).

## Open Questions

- Exact Flutter/Dart stable version to pin at Step 5.
- Minimum Android API level and iOS version (`ADR-013` / `OTD-007`).

## References

- https://flutter.dev
- `docs/02-architecture/TECHNOLOGY_STACK.md`
