---
title: Multiple Profiles
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Multiple Profiles

## Purpose

Defines requirements for creating, isolating, switching, protecting, and deleting multiple locally stored profiles inside ASCEND.

## Confirmed Requirements

- **Multiple local profiles supported:** Families, siblings, partners, or individuals managing distinct routines can share one device.
- **No email or phone number required:** Profile creation needs zero external registration.
- **Logical separation:** Every profile's records, goals, preferences, drafts, reflections, achievements, and reports stay separated from other profiles.
- **Profile switching:** Clear, fast switcher showing active profile identity.
- **Profile deletion & cleanup:** Deleting a profile removes its associated data, caches, scheduled notifications, and widget snapshots safely after explicit confirmation.
- **Optional lock consideration:** Consider optional PIN or biometric protection per profile (proposed).

## Proposed Capabilities

- Display alias, optional original character avatar, preferred units, and personal targets per profile.
- Opt-in toggle for participating in the on-device **Local League** (so a private user or minor profile isn't unexpectedly displayed).
- Clear warning and confirmation step before deleting a profile (e.g., typing the profile alias or confirming irreversible local deletion unless user has an encrypted backup).
- Optional per-profile PIN (salted, memory-hard hash) with OS biometric unlock convenience.

## Security & Privacy Notes

- Switching away from a profile clears in-memory state and unsaved temporary views belonging to it.
- Remember: a forgotten PIN on an offline-only app cannot be recovered via email — design recovery/warning UX carefully before shipping optional locks (see Open Questions).

## Related Documents

- [[USER_ROLES_AND_PROFILES]]
- [[PROFILE_DATA_ISOLATION]]
- [[LOCAL_LEAGUE_AND_RANKINGS]]
- [[BACKUP_AND_RESTORE]]
- [[LOCAL_DATA_SECURITY]]

## Open Questions

- Should optional PIN lock use a **single recovery caveat** (*"Resetting a forgotten PIN deletes this profile unless restored from encrypted backup"*) or an alternative local recovery key?
- What maximum practical number of profiles should be supported and tested (e.g., 5–10)?
- Should the decision between single DB (`profile_id`) vs. per-profile DB files be locked prior to Step 3?
