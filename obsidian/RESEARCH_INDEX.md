---
title: Research Index
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - obsidian
  - research
---

# Research Index

## Purpose

Tracks upcoming technical spikes, dataset evaluations, UX benchmarks, and legal/compliance research needed before Step 3+ implementation. No completed research findings are claimed yet.

*Store detailed research notes inside `obsidian/research/` as topics are investigated.*

## Planned Research Topics

| ID | Topic | Goal | Related Decision / Doc | Status |
| :--- | :--- | :--- | :--- | :--- |
| `RES-001` | **SQLite Encryption with Drift** | Compare maintained bindings, Android/iOS build reliability, performance, and licensing | `OTD-001` · [[DATA_ENCRYPTION]] · [[TECHNICAL_FEASIBILITY_REPORT]] | **Partial** (Step 11 desktop PASS; Android R8 & iOS pending) |
| `RES-002` | **On-Device OCR & Local Parsers** | Evaluate Dart/native PDF, DOCX, XLSX, and offline OCR engines for size, accuracy, and privacy | `OTD-004`, `OTD-005` · [[SMART_IMPORT]] · [[TECHNICAL_FEASIBILITY_REPORT]] | **Partial** (Tier 1/2 Dart PASS; native PDF/OCR pending) |
| `RES-003` | **Backup Crypto Libraries** | Benchmark Argon2id + AEAD Dart/native options on mid-range Android hardware | `OTD-003` · [[BACKUP_AND_RESTORE]] · [[TECHNICAL_FEASIBILITY_REPORT]] | **Partial** (desktop Dart PASS; Android ARM pending) |
| `RES-004` | **Offline Nutrition & Exercise Datasets** | Identify accurate, commercially licensed datasets (including Indian foods) | `OTD-011` · [[NUTRITION]] · [[TECHNICAL_FEASIBILITY_REPORT]] | **Complete (Food)** (IFCT 2017 restricted; USDA CC0 recommended) |
| `RES-005` | **Android / iOS Widgets & Notifications** | Verify `WidgetKit` / Glance bridge options and exact-alarm/reboot policies | `OTD-008`, `OTD-009` · [[HOME_SCREEN_WIDGETS]] · [[TECHNICAL_FEASIBILITY_REPORT]] | **Partial** (iOS 64-cap caught; device/iOS tests pending) |
| `RES-006` | **Local PDF Font Bundling** | Test Unicode/multilingual PDF rendering offline and measure bundle size impact | `OTD-010` · [[ANALYTICS_AND_REPORTS]] | Not Started |
| `RES-007` | **India DPDP & Youth Safety Brief** | Prepare structured questions for qualified legal counsel review | [[INDIA_DPDP_CONSIDERATIONS]], [[CHILD_SAFETY_REQUIREMENTS]] | Not Started |
| `RES-008` | **Liquid-Glass Accessibility Study** | Validate readable translucency vs. opaque fallbacks across light/dark modes & ages 12–65 | [[THEME_SYSTEM]], [[ACCESSIBILITY_REQUIREMENTS]] | Not Started |

## Related Notes

- [[ASCEND_DASHBOARD]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[DECISION_LOG]]
