---
title: Profile Management Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - profiles
  - milestone-8
---

# Profile Management Flows

## Purpose

Covers every multi-profile lifecycle flow (`S-05`, `S-06`, `S-10`, `S-11`, `S-12`, `S-58`, `S-59`) preserving strict local isolation and user data safety.

## Flows

### 1. Create Profile (`S-10` → `S-05` → `S-06`)
- Tap **Add profile** → enter display alias (required, unique display hint if duplicated) → optional avatar/character + units → optional Local League opt-in (**default off for new minor/private profiles**) → saved atomically inside isolated `profile_id` scope.

### 2. Edit Profile & Change Avatar (`S-11`)
- Update alias, avatar/character, minimal mode, units, or Local League opt-in. Changes apply strictly to that profile.

### 3. Switch Active Profile (`S-10`)
1. Tap active profile avatar chip on Home (or *More → Switch profile*).
2. If an active workout or unsaved Smart Import edit exists on the outgoing profile, prompt: *Pause & save draft / Keep editing*.
3. If target profile has PIN/biometric lock enabled → route to `S-12` **before** loading its private data.
4. On switch: clear outgoing in-memory state/timers and mount incoming profile's dashboard.

### 4. Optional PIN / Biometric Lock (`S-11`, `S-12`)
- Enable inside *Edit Profile → Profile Protection*.
- Set 4–6+ digit PIN (confirmed twice) + optional biometric unlock toggle.
- **Honest warning shown before saving:** *"ASCEND has no cloud recovery. If you forget your PIN, you cannot unlock this profile without deleting it or restoring an encrypted backup."*
- Failed PIN attempts trigger calm escalating cooldown feedback (never loses data silently).
- On lock screen `S-12`: biometric button (if enrolled) + numeric PIN pad; never shows profile health stats on lock screen.

### 5. Delete Profile (`S-59`)
1. Requires profile unlock if locked.
2. Clear confirmation dialog listing **what will be deleted permanently**: all meals, hydration, workouts, sleep, reflections, achievements, import drafts, scheduled reminders, and widget snapshots for *that* profile (other profiles stay untouched!).
3. Suggest *Export encrypted backup first* action right inside the warning.
4. Explicit type-alias or deliberate confirm checkbox → button labeled **Delete `<Name>` permanently** (never vague *OK*).
5. If deleting the **last** profile → smoothly return to `S-02` Welcome.

### 6. Export Profile Data & Encrypted Backup (`S-58`)
- Choose scope (**This profile only** or **All profiles on this device**).
- Choose passphrase (with strength guidance + **zero cloud recovery warning**).
- Background isolate builds `.ascendbak` (`Argon2id` + `AES-256-GCM`) → save via OS picker or explicit share sheet → temp cleanup.

### 7. Import / Restore Backup, Conflicts & Corruption (`S-58`)
- Pick `.ascendbak` → enter passphrase → decrypt & verify AEAD tag in **staging area**.
- **Invalid / Corrupted / Wrong Passphrase:** Plain-language error (*"Wrong passphrase or damaged backup file. Your existing data was not changed."*) + *Try again* / *Cancel*.
- **Schema Newer Than App:** Explain clearly (*"This backup was created with a newer version of ASCEND. Update the app to restore it safely."*) — live DB untouched.
- **Conflict (Matching Profile Alias / ID Exists):** Offer clear user choice:
  - **Import as new separate profile** *(recommended safe default!)*
  - **Replace existing workspace** *(requires extra destructive confirmation + auto-warning)*
- Never silently merge or overwrite existing records.

## Related Documents
- [[PROFILE_DATA_ISOLATION]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[MULTIPLE_PROFILES]]
- [[01-onboarding-and-profiles]]
