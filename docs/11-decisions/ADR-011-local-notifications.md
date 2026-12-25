---
title: "ADR-011: Local Notifications Strategy"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-011: Local Notifications Strategy

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-011` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval & Device Testing |
| **Related Docs** | [[NOTIFICATIONS]], [[ANDROID_PLATFORM_ARCHITECTURE]], [[IOS_PLATFORM_ARCHITECTURE]] |

## Context

ASCEND needs customizable offline reminders (hydration, workouts, meals, sleep/wind-down, daily reflection, workout rest timer) without remote push infrastructure (no FCM/APNs server).

## Requirements

- 100% local OS scheduling.
- Quiet hours, per-category toggles, neutral lock-screen privacy copy.
- Clean cancellation on profile deletion.
- Respect Android permissions/alarm restrictions and iOS 64-pending-notification limit.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`flutter_local_notifications` (`18.x+`, BSD-style permissive)** | Mature, widely used, works fully offline on Android & iOS | Careful handling needed for Android 13+ permission, reboot rescheduling, exact-alarm policy, and iOS 64-limit |
| **`awesome_notifications`** | Rich templates | Heavier feature surface & extra licensing/maintenance considerations |
| **Firebase Cloud Messaging (FCM)** | Remote push | **Rejected:** requires cloud backend & violates offline-first baseline |

## Evaluation Criteria

Offline operation, permissive license, maintenance, privacy, and platform policy compliance.

## Decision

**Proposed:** Adopt **`flutter_local_notifications`** wrapped behind `NotificationService` (`core/notifications/`), defaulting to **inexact** scheduled reminders (battery- & Play-policy-friendly) and budgeting scheduled slots carefully within iOS's 64-notification ceiling.

## Consequences

- **Positive:** Zero push server, neutral private copy, customizable reminders.
- **Negative / Trade-offs:** Cannot guarantee exact-to-the-second delivery on aggressive Android OEM battery savers; documented honestly to users.

## Risks

- Dropped reminders after OEM aggressive Doze or reboot if user restricts background/autostart.

## Open Questions

- Should workout rest timers use exact alarms/foreground notification only, or evaluate Play policy justification for `SCHEDULE_EXACT_ALARM`?

## References

- https://pub.dev/packages/flutter_local_notifications
- `docs/05-features/NOTIFICATIONS.md`
