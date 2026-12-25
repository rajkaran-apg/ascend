---
title: "ADR-013: Android and iOS Home-Screen Widgets"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - features
---

# ADR-013: Android and iOS Home-Screen Widgets

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-013` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval & macOS/Xcode Access |
| **Related Docs** | [[HOME_SCREEN_WIDGETS]], [[ANDROID_PLATFORM_ARCHITECTURE]], [[IOS_PLATFORM_ARCHITECTURE]], [[PLATFORM_INTEGRATION]] |

## Context

ASCEND plans home-screen widgets displaying quick daily progress (e.g., hydration, workout/rest status, streak) without exposing private journal text, body weights, or encryption keys.

## Requirements

- Native Android (`AppWidget`/Glance) and iOS (`WidgetKit`) support.
- Minimal non-sensitive snapshot storage only.
- Lock-aware privacy masking for PIN/biometric-protected profiles.
- Respect OS refresh limits (never promise real-time guaranteed refreshes).

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`home_widget` (MIT) + Native Kotlin/Swift UI Extensions** | Thin maintained bridge, true native OS widget performance & battery efficiency | Requires small native Kotlin (Android) + SwiftUI/WidgetKit (iOS via macOS/Xcode) implementations |
| **Custom MethodChannel** | Zero package dependency | Re-invents bridge boilerplate already maintained by `home_widget` |

## Evaluation Criteria

Battery efficiency, privacy isolation, maintenance, MIT license, and feasibility given Windows-first dev setup.

## Decision

**Proposed:** Adopt **`home_widget` (MIT)** backed by minimal non-sensitive JSON snapshots (Android `SharedPreferences`; iOS App Group `UserDefaults`), scheduled **after** core tracking MVP stabilization (post-v1.0 candidate if timeline is tight).

## Consequences

- **Positive:** Clean native feel and strong security boundary (no DB keys exposed to widget extension!).
- **Negative / Trade-offs:** iOS `WidgetKit` requires macOS/Xcode and Apple App Group provisioning.

## Risks

- OS-throttled widget refresh delays; multi-profile binding UX confusion.

## Open Questions

- Ship widgets in `v1.0` or `v1.1`?
- Bind each widget instance to a chosen profile or follow the active profile?

## References

- https://pub.dev/packages/home_widget
- `docs/05-features/HOME_SCREEN_WIDGETS.md`
