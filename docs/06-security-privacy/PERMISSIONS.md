---
title: Permissions
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
  - privacy
---

# Permissions

## Purpose

Defines ASCEND's least-privilege permission policy for Android and iOS so the app requests **only** what a user-initiated feature genuinely needs, at the moment it needs it.

## Least-Privilege Permission Matrix (Proposed)

| Permission / Capability | Purpose | Requested When | Required for Core App? |
| :--- | :--- | :--- | :--- |
| **Notifications** (Android 13+ / iOS) | Customizable local reminders & workout timer alerts | When user enables reminders | No — app works fully without |
| **File Picker / Document Access** (SAF / iOS Document Picker) | Select local files for Smart Import or backup restore; save PDF/CSV/backups | Only on explicit user tap | No — scoped OS pickers avoid broad storage access |
| **Photo Picker** (Android / iOS) | Select JPG/PNG plan screenshots for Smart Import | Only on explicit user tap | No — prefer OS limited photo picker |
| **Biometrics** (`Face ID` / `Touch ID` / `BiometricPrompt`) | Optional profile lock unlock | Only if user enables biometric lock | No |
| **Camera** *(Optional / Deferred)* | Scanning a printed plan photo directly for Smart Import (if added later) | Only if user taps Scan | No — not required if picking photos suffices |
| **Exact Alarms** (Android — *Open*) | Timely workout rest timers / reminders | Only if justified and compliant with Play policies | **Open** — evaluate inexact vs. exact |

## Permissions Explicitly NOT Requested (Baseline)

- Location (fine/coarse/background)
- Contacts / Call logs / SMS
- Microphone
- Broad all-files storage access (`MANAGE_EXTERNAL_STORAGE`)
- Advertising ID / App Tracking Transparency (`ATT`)
- Background internet / telemetry (verify merged manifests for `INTERNET` permission — see Open Questions)

## UX Rules

- Never spam permissions during initial launch/onboarding.
- Explain plainly *why* a permission is requested before invoking the OS prompt.
- Degrade gracefully if denied (e.g., show reminder toggle as off with a link to OS settings if later desired).

## Related Documents

- [[PRIVACY_BY_DESIGN]]
- [[NOTIFICATIONS]]
- [[SMART_IMPORT]]
- [[ANDROID_RELEASE_PLAN]]
- [[IOS_RELEASE_PLAN]]

## Open Questions

- Should production builds omit `android.permission.INTERNET` entirely if zero online features ship in v1.0?
- Will Android exact-alarm policies allow ASCEND's reminder/timer use case, or should reminders use standard scheduled windows?
