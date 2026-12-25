---
title: Data Flow
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
---

# Data Flow

## Purpose

Maps the primary data flows through ASCEND — covering normal logging, historical edits, Smart Import review, reports, widgets, and encrypted backups.

## 1. Standard Record Write & Recalculation Flow

```mermaid
flowchart LR
    UI["User Action (Create / Edit / Delete)"] --> Valid["Validation & Active profile_id Scope"]
    Valid --> UC["Domain Use Case"]
    UC --> Repo["Repository Implementation"]
    Repo --> DB["Encrypted Local DB (Atomic Write)"]
    DB --> Inval["Invalidate Affected Aggregates / Providers"]
    Inval --> Views["Reports, Calendar, Achievements, Local League"]
    Inval -. Safe Snapshot .-> Widget["Home-Screen Widget"]
```

- Every mutation includes explicit `profile_id` scoping.
- Historical edits trigger recalculation of derived daily, weekly, and monthly metrics so UI and exported reports never drift out of sync.

## 2. Smart Import Data Flow (Draft-First)

```mermaid
flowchart LR
    File["User-Selected Local File"] --> Guard["File Type / Size / Safety Check"]
    Guard --> Parse["Local Parser / OCR (Background Isolate)"]
    Parse --> Draft["Editable Import Draft (Uncertainties Flagged)"]
    Draft --> Review["User Review & Manual Corrections"]
    Review -- Approved --> Commit["Atomic Write to Active Profile"]
    Review -- Cancelled --> Discard["Delete Temporary Draft / Copy"]
```

- Raw imported files never leave the device.
- Unapproved drafts **never** mutate active nutrition, workout, or calendar tables.
- Temporary extraction copies are deleted once approved or discarded.

## 3. Report Export & Optional Sharing Flow

1. User requests report (type + date range + format).
2. Active profile's authorized records are queried and aggregated locally.
3. Local generator renders PDF or CSV inside app-managed temporary/export storage.
4. User saves locally or explicitly invokes the OS share sheet.
5. Temporary export artifacts follow a clear cleanup policy (see [[LOCAL_STORAGE_SECURITY]]).

## 4. Backup & Restore Flow

- **Backup:** Serialize selected data → encrypt with user-protected backup key/passphrase + integrity tag → save to user-chosen location.
- **Restore:** Read archive → verify integrity & schema compatibility → decrypt → validate → stage → atomically commit after explicit user confirmation.

## Related Documents

- [[SYSTEM_ARCHITECTURE]]
- [[APPLICATION_ARCHITECTURE]]
- [[DATABASE_OVERVIEW]]
- [[SMART_IMPORT]]
- [[BACKUP_AND_RESTORE]]

## Open Questions

- Should derived daily/weekly summaries be computed on the fly from raw entries or cached/materialized for performance (see [[DATA_MODEL_REQUIREMENTS]])?
- How long should temporary generated PDF/CSV export files remain inside app cache before automatic deletion?
