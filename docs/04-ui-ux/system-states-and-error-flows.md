---
title: System States and Error Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - states
  - errors
  - milestone-8
---

# System States & Error Flows

## Purpose

Defines consistent, calm, non-technical UX behavior for all 14 system states and edge cases across ASCEND — grounded in [[ERROR_HANDLING_ARCHITECTURE]] and offline-first principles.

## System States Matrix

| State / Edge Case | Expected UX Behavior | Recovery / Next Action |
| :--- | :--- | :--- |
| **1. First-Time Empty** | Friendly card with subtle icon/character + 1 short sentence + 1 primary CTA (e.g., *Import a plan* or *Log first meal*). Never blank white/navy space! | Start logging or import |
| **2. Normal Populated** | Clear hierarchy, calm contrast, scannable metrics, minimal clutter | Primary daily actions |
| **3. Loading / Processing** | Static/gentle skeleton placeholders for fast views; **determinate progress + Cancel** for Smart Import OCR, PDF export, and `.ascendbak` Argon2id crypto | Wait or Cancel cleanly |
| **4. Success** | Inline confirmation check or brief floating snackbar (with **Undo** for logs/deletes); calm tone | Continue seamlessly |
| **5. Error** | Non-technical plain-language explanation, `status.error` icon + text, zero raw SQL/stack traces, preserve unsaved input | *Retry* / *Cancel* / *Help* |
| **6. Offline (Normal!)** | **Zero error screens or nagging red offline banners!** Core app behaves identically offline | None needed (subtle `Offline-ready` note only inside Privacy/Settings) |
| **7. Invalid Input** | Inline validation directly below the offending field (`border` + icon + clear hint, e.g., *"Enter a value above 0"*); keep user's typed value | Fix field & resubmit |
| **8. Missing Permissions** | Explain benefit first; if denied, degrade gracefully (reminder toggle off, photo picker alternative, manual entry) | Optional *Open Settings* button |
| **9. Interrupted Operation** | Cancelling file picker, biometric prompt, or share sheet is treated as normal cancel (no red error!). Cancelling Smart Import or export wipes temp copy | Return cleanly to previous screen |
| **10. Duplicate Entries** | Smart Import flags duplicates in `S-19`; manual custom food/profile creation warns softly if exact alias exists | *Keep existing* / *Replace* / *Add separate* |
| **11. Deleted Data** | Logs/meals offer transient **Undo** snackbar; profile/backup destructive deletes require explicit confirmation showing exact scope | Undo or restore from `.ascendbak` |
| **12. Corrupted Local Data / DB Key Fail** | **Fail closed!** Never silently wipe or recreate an empty DB. Show dedicated calm recovery screen explaining the problem without jargon | *Retry unlock* / *Restore encrypted backup* |
| **13. Profile Switch Mid-Operation** | If active workout or unsaved import/reflection edit exists, prompt *Save draft / Pause workout / Keep editing* before switching; clear RAM caches cleanly after switch | Safe context swap |
| **14. Unexpected App Close / OS Kill** | Active workouts auto-save every set (surface *Resume workout* banner on relaunch); Smart Import drafts persist until approved/discarded; orphaned temp files swept on startup | Resume smoothly |

## Key Rule
**Never blame the user, never lose unsaved input silently, and never show an internet error for an offline-first app.**

## Related Documents
- [[ERROR_HANDLING_ARCHITECTURE]]
- [[smart-import-user-flow]]
- [[profile-management-flows]]
- [[05-insights-settings-states]]
