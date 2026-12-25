---
title: User Roles and Profiles
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - requirements
---

# User Roles and Profiles

## Purpose

Defines ASCEND's local-first concept of user roles and profiles — emphasizing that ASCEND does **not** use cloud accounts or remote server roles by default.

## Roles Model

Because ASCEND has no mandatory backend, there are no server-side `admin`, `moderator`, or `cloud tenant` roles in the baseline product.

| Role / Context | Description | Scope | Status |
| :--- | :--- | :--- | :--- |
| **Local Profile Owner** | Primary user interacting with their own profile's fitness, nutrition, hydration, recovery, reflection, and settings | Single profile's isolated records | Confirmed |
| **Device Profile Manager** | Any authorized user on a shared device who creates, switches between, or initiates deletion of local profiles (subject to optional lock controls) | Device-level profile directory (not other locked profiles' private data) | Proposed |
| **Parent / Guardian (Conceptual)** | Legal/safety consideration for minor profiles (ages 12–17) regarding consent, privacy policy, and healthy defaults; no cloud account portal assumed | Legal & UX planning context | Proposed — Legal review required |

## Profile Lifecycle

1. **Creation:** Name/display alias, optional avatar/motivational character preference, goals, units (metric/imperial), and optional age-band/preferences — **no email or phone required**.
2. **Active Session:** One active profile context at a time. All repository reads/writes are scoped to the active `profile_id`.
3. **Switching:** Explicit switch action; if the target profile has an optional PIN/biometric lock enabled (proposed), verify before loading its private data.
4. **Export / Backup:** User-initiated encrypted backup of a profile or device workspace (exact granularity open — see [[BACKUP_AND_RESTORE]]).
5. **Deletion:** Explicit confirmation flow (plus optional lock check) that deletes profile-scoped records, derived caches, scheduled notifications, and widget snapshots referencing that profile.

## Profile Data Boundaries

- **Isolated per profile:** Meals, planned meals, custom foods, hydration logs, workouts, templates, sleep/recovery logs, daily reflections, personal settings, reminders, achievements, imported drafts, and report caches.
- **Shared device-level metadata:** App theme fallback (if not per-profile), profile selector metadata (non-sensitive display alias/avatar), and local league summary projections (only non-sensitive ranking metrics, if opted into local league).

## Related Documents

- [[MULTIPLE_PROFILES]]
- [[PROFILE_DATA_ISOLATION]]
- [[TARGET_AUDIENCE]]
- [[CHILD_SAFETY_REQUIREMENTS]]

## Open Questions

- Should theme preference and notification sound be global or per-profile?
- Can a user mark a profile as *hidden/excluded* from the Local League on a shared device?
- Should deleting the *last* remaining profile reset the app to onboarding?
- How should guardian consent/awareness be handled for minor profiles on an offline-only app (pending legal review)?
