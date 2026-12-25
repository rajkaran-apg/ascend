---
title: Notifications
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Notifications

## Purpose

Defines requirements for ASCEND's customizable, 100% **local** notification system (no push server or cloud messaging required).

## Confirmed Requirements

- **Local only:** All notifications are scheduled on-device using OS notification APIs. No Firebase Cloud Messaging / remote push servers required.
- **User control:** Every reminder category can be independently enabled, customized (time/frequency/days), or disabled.
- **Permission respect:** Request OS notification permission only in context (when the user enables reminders), explain *why*, and function smoothly if denied.
- **Hydration safety:** Hydration reminders stop encouraging extra water once the user's healthy daily target is reached.

## Proposed Notification Categories

| Category | Example Purpose | Default (Proposed) |
| :--- | :--- | :--- |
| **Hydration Reminders** | Periodic gentle water prompts within active hours | Off until user opts in / configures |
| **Workout Reminder** | Optional alert for scheduled training day | Off until user configures |
| **Meal Planning / Check-In** | Optional meal-time prompt | Off until user configures |
| **Sleep / Wind-Down** | Optional evening bedtime cue | Off until user configures |
| **Daily Reflection** | Optional calm evening journal reminder | Off until user configures |
| **Rest Timer Alert** | Local completion alert during an active workout | Controlled inside workout timer |

## Privacy & UX Safeguards

- **Quiet hours:** Respect user-configured sleep/quiet windows across all reminder types.
- **Lock-screen privacy:** Keep notification copy neutral and non-sensitive (e.g., *"Time for your daily check-in"*) — never leak reflection content, body weights, or private meal details on the lock screen.
- **Profile cleanup:** Deleting a profile cancels all scheduled notifications associated with that profile.
- **OS reliability:** Handle Android 13+ runtime notification permission, exact vs. inexact alarm restrictions, device reboot rescheduling, and iOS notification limits gracefully (exact strategy pending prototype).

## Related Documents

- [[HYDRATION]]
- [[WORKOUTS]]
- [[DAILY_REFLECTION]]
- [[PERMISSIONS]]
- [[OFFLINE_FIRST_ARCHITECTURE]]

## Open Questions

- Should multi-profile devices show the profile alias in a reminder notification, or keep text generic when privacy mode is active?
- How should exact-alarm permissions be handled on modern Android without hurting battery life or Play Store review?
