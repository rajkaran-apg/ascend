---
title: Decision Log
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - obsidian
  - decisions
---

# Decision Log

## Purpose

High-level Obsidian summary distinguishing **confirmed product direction** from **proposed technical decisions** still awaiting formal ADR approval.

For full ADR governance and open items, see [[ADR_INDEX]] and [[OPEN_TECHNICAL_DECISIONS]].

## Confirmed Product Direction (From Step 2 Brief)

| Date | Area | Confirmed Direction |
| :--- | :--- | :--- |
| 2026-12-25 | Product | Offline-first personal fitness & self-improvement app; tagline *"Eat with discipline. Train with purpose. Become unstoppable."* |
| 2026-12-25 | Privacy | On-device storage by default; no mandatory cloud backend, online AI, email/phone signup, ads, or analytics SDKs |
| 2026-12-25 | Smart Import | Local-only processing into editable drafts; highlight uncertainty; never silently invent data |
| 2026-12-25 | Safety | No reward for overtraining, undereating, or excessive water intake; rest days are never failures; no false sleep-stage claims |
| 2026-12-25 | Profiles & League | Multiple local profiles with logical separation; Local League clearly distinct from global online rankings; deterministic tie-breakers |
| 2026-12-25 | Branding & IP | Original anime-inspired characters only; dark & light themes; broad accessibility (~12–65) |
| 2026-12-25 | Documentation | Keep docs Obsidian-compatible inside existing vault; **do not** create a second vault or edit existing vault config |

## Pending Technical Decisions (All Currently `Proposed` / `Open`)

- Framework & architecture (`ADR-001`–`ADR-003`): Flutter/Dart, Clean Architecture + Riverpod + GoRouter, Drift/SQLite.
- Security & storage (`ADR-004`–`ADR-006`, `ADR-009`): SQLite encryption package, single vs. per-profile DB, backup KDF/AEAD, OS backup exclusion & `INTERNET` permission.
- Features & platform (`ADR-007`, `ADR-008`, `ADR-010`): Smart Import format tiering & OCR engine, Local League scoring/tie-breaker formula, minimum OS versions & widget bridge.
- Legal/policy decisions (require counsel): launch jurisdictions, minimum age floor, DPDP applicability, disclaimers, trademark clearance.

## Related Notes

- [[ASCEND_DASHBOARD]]
- [[ADR_INDEX]]
- [[ADR_TEMPLATE]]
- [[OPEN_TECHNICAL_DECISIONS]]
