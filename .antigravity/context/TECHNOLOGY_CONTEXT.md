---
title: Technology Context
project: ASCEND
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# Technology Context

> **Important:** All items below represent the **proposed** technical direction, **not** approved ADRs or installed packages. No Flutter project or dependencies exist yet.

## Proposed Stack Direction

- **Framework / Language:** Flutter & Dart (single shared codebase for Android & iOS)
- **Architecture:** Clean Architecture, feature-first (`app/mobile/lib/{app,core,features,shared}/`)
- **State Management:** Riverpod (profile-scoped invalidation)
- **Navigation:** GoRouter
- **Local Database:** Drift + SQLite
- **Encryption & Keys:** Maintained SQLite encryption solution *(TBD)* + `Android Keystore` / `Apple Keychain`
- **Backup / Restore:** Local encrypted archive (AEAD + memory-hard KDF — *TBD*)
- **Notifications:** Local OS notification APIs (no push backend)
- **Exports & Sharing:** Local PDF/CSV generation + OS native share sheet
- **Widgets:** Native extensions (`WidgetKit` / Android widgets) + bridge plugin *(TBD)*
- **Smart Import:** Local parsers / on-device OCR for phased formats *(TBD)*

## Excluded by Default

- Mandatory cloud backend, online AI services, ad SDKs, third-party analytics SDKs.

## Environment Constraint

- Current development machine is **Windows**; iOS compilation, signing, `WidgetKit`, and App Store submission require macOS/Xcode access or macOS CI (`KI-001`, `OTD-017`).

## Authoritative Docs

- `docs/02-architecture/TECHNOLOGY_STACK.md`
- `docs/02-architecture/SYSTEM_ARCHITECTURE.md`
- `docs/02-architecture/APPLICATION_ARCHITECTURE.md`
- `docs/03-database/DATABASE_OVERVIEW.md`
- `docs/11-decisions/ADR_INDEX.md`
- `docs/11-decisions/OPEN_TECHNICAL_DECISIONS.md`
