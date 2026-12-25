---
title: Home Screen Widgets
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Home Screen Widgets

## Purpose

Defines proposed requirements and privacy/platform constraints for Android and iOS home-screen widgets.

## Proposed Capabilities

- **Small widget:** Quick hydration progress + optional single-tap quick-add (platform permitting) or launch shortcut.
- **Medium widget:** Today's balanced overview (hydration, workout/rest status, meals logged count).
- **Discipline snippet:** Current streak indicator honoring planned rest days.
- **Quick navigation deep links:** Tapping a widget opens the matching screen inside ASCEND.

## Privacy & Security Requirements

- **Minimize exposed data:** Because home screens are visible without unlocking the app (and sometimes on lock screens), widgets must **never** display private reflection text, detailed body weights, or sensitive health notes.
- **Profile lock awareness:** If the linked profile uses an optional PIN/biometric lock, offer a privacy-masked display option (e.g., generic progress icon only or hidden values) and require unlock when tapping through.
- **Safe shared container:** Only push minimal non-sensitive summary snapshots to platform widget storage (Android `SharedPreferences` / DataStore or iOS App Group container) — never expose the main database encryption key directly unless strictly justified and reviewed.

## Platform & Technical Constraints

- Requires native widget extensions (`WidgetKit` on iOS; `AppWidget` / Glance on Android) plus a maintained Flutter bridge plugin.
- OS limits widget refresh frequency; design widgets to update cleanly on app-side mutations and avoid excessive polling.
- Both dark and light theme styling must look crisp on varied wallpapers.

## Related Documents

- [[SYSTEM_ARCHITECTURE]]
- [[TECHNOLOGY_STACK]]
- [[LOCAL_STORAGE_SECURITY]]
- [[PROFILE_DATA_ISOLATION]]
- [[OPEN_TECHNICAL_DECISIONS]]

## Open Questions

- Should home-screen widgets be included in v1.0 or scheduled for v1.1 after core app stabilization?
- On multi-profile devices, should each widget instance bind to a user-selected profile or always follow the active profile?
