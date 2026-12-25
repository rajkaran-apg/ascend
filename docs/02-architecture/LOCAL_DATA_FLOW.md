---
title: Local Data Flow
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Local Data Flow

## Purpose

Maps every primary local data flow inside ASCEND — reads, writes, historical recalculations, profile switching, Smart Import staging, report exports, widgets, and encrypted backups.

## 1. Authoritative Write & Recalculation Flow

```mermaid
flowchart LR
    Action["User Create / Edit / Delete"] --> Ctrl["Riverpod Controller"]
    Ctrl --> UC["Domain Use Case\n(Validation + Rules)"]
    UC --> Repo["Repository Impl\n(Scoped to active profile_id)"]
    Repo --> Tx["Encrypted Drift DB Transaction"]
    Tx --> Event["Domain Invalidation Signal"]
    Event --> Providers["Dependent Providers\n(Home, Calendar, Reports, Achievements, League)"]
    Event -. Minimal Snapshot .-> Widget["Home-Screen Widget Bridge"]
```

- All mutations validate input and attach the authoritative `activeProfileId`.
- Multi-table updates execute inside one atomic transaction.
- Editing a past meal, water log, workout, sleep entry, or reflection invalidates affected read models so UI, calendar, streaks, Local League, and exported reports never disagree.

## 2. Reactive Local Read Flow

- Feature screens watch Riverpod `StreamProvider` / `AsyncNotifier` providers backed by Drift reactive `.watch()` queries filtered by `activeProfileId`.
- Database changes automatically push fresh typed domain objects to active UI screens without manual polling.

## 3. Profile Switch & Isolation Flow

1. User chooses Target Profile.
2. If locked, verify PIN/biometric **before** switching `activeProfileId`.
3. Close/discard unsaved transient forms (or prompt user if active workout/draft exists).
4. Swap `activeProfileId` inside the session provider → Riverpod automatically disposes/invalidates all profile-scoped providers (`ref.watch(activeProfileIdProvider)`).
5. Cancel/re-scope any active profile-bound in-memory timers.
6. Mount the Target Profile's clean dashboard.

## 4. Smart Import Staging Flow

```mermaid
flowchart LR
    Pick["file_picker (User Tap)"] --> Guard["Validate Type / Size / Limits"]
    Guard --> Copy["App-Private Temp Copy"]
    Copy --> Worker["Background Isolate\n(Extract / OCR / Parse)"]
    Worker --> Draft["ImportJob + ReviewItems\n(Confidence & Warnings Flagged)"]
    Draft --> Edit["User Edits / Resolves Warnings"]
    Edit -- Approve --> Commit["Atomic Write via Target Domain Contract"]
    Edit -- Cancel --> Wipe["Delete Draft + Temp Copy"]
    Commit --> WipeTemp["Delete Temp Copy"]
```

## 5. Report Export & Encrypted Backup Flows

- **Reports:** Query profile-scoped authoritative records → aggregate for period (`daily`/`weekly`/`monthly`) → render PDF (`pdf`) or sanitized CSV (`csv`) into app-private temp file → preview/save (`file_picker` / `printing`) or explicit user-triggered `share_plus` → schedule temp cleanup.
- **Backups:** See [[SECURE_BACKUP_ARCHITECTURE]] for exact KDF, AEAD, and staged-restore verification flow.

## Related Documents

- [[OFFLINE_FIRST_ARCHITECTURE]]
- [[HISTORICAL_DATA_INTEGRITY]]
- [[SMART_IMPORT_ARCHITECTURE]]
- [[ANALYTICS_ARCHITECTURE]]
- [[STATE_MANAGEMENT_ARCHITECTURE]]
