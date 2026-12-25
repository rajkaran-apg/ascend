---
title: System Architecture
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

# System Architecture

## Purpose

Provides the finalized conceptual system architecture for **ASCEND** — an offline-first, single-device mobile application built for Android and iOS with zero mandatory cloud backend.

## Architectural Style Summary

- **Client-only offline-first architecture:** All core business logic, tracking, scoring, document parsing, reporting, and encrypted backup/restore execute locally on the user's device.
- **Modular feature-first Clean Architecture:** Presentation, Domain, Data, and Core layers enforce strict one-way dependencies (see [[APPLICATION_ARCHITECTURE]], [[DEPENDENCY_RULES]]).
- **Zero hidden egress:** No background APIs, cloud AI, ads, or analytics SDKs. External sharing is strictly explicit and OS-mediated (see [[NETWORK_INDEPENDENCE]]).

## System Context Diagram

```mermaid
flowchart TB
    User["User (Ages ~12–65)"]

    subgraph Device["User's Android / iOS Device"]
        subgraph App["ASCEND Mobile App (Flutter / Dart)"]
            UI["Presentation Layer\n(Screens, Widgets, Theme, A11y)"]
            State["Riverpod State & Controllers\n(Profile-Scoped)"]
            Router["GoRouter Navigation\n(Guards & Safe Routes)"]
            Domain["Domain Layer (Pure Dart)\n(Entities, Use Cases, Rules, Scoring)"]
            Data["Data Layer\n(Repos, Mappers, Drift DAOs, Local Parsers)"]
            Core["Core Infrastructure\n(DB, Crypto, Logging, Errors, Files, Perms)"]
        end

        KeyStore["Android Keystore / Apple Keychain\n(flutter_secure_storage)"]
        DB["Encrypted SQLite DB\n(Drift + sqlite3mc — Proposed)"]
        PrivateFS["App-Private File Sandbox\n(Temp Import / Export / Staging)"]
        Notif["OS Local Notifications\n(flutter_local_notifications)"]
        Widgets["Native Home-Screen Widgets\n(AppWidget/Glance · WidgetKit)"]
        Share["OS Native Share Sheet / File Saver\n(share_plus · file_picker)"]
    end

    User --> UI
    User --> Widgets
    UI --> State
    UI --> Router
    State --> Domain
    Domain --> Data
    Data --> Core
    Core --> KeyStore
    Core --> DB
    Core --> PrivateFS
    Core --> Notif
    Core -. Non-sensitive Snapshot .-> Widgets
    Core -. User-Initiated Only .-> Share
```

## Subsystems

| Subsystem | Responsibility | Detailed Architecture Doc |
| :--- | :--- | :--- |
| **Application Layers** | Clean Architecture + feature-first boundaries + error handling | [[APPLICATION_ARCHITECTURE]], [[FEATURE_MODULE_BOUNDARIES]], [[DEPENDENCY_RULES]], [[ERROR_HANDLING_ARCHITECTURE]] |
| **State & Navigation** | Riverpod profile-scoped state & GoRouter guarded routing | [[STATE_MANAGEMENT_ARCHITECTURE]], [[NAVIGATION_ARCHITECTURE]] |
| **Persistence & Integrity** | Drift/SQLite model, profile isolation, migrations, historical recalculation | [[DATABASE_OVERVIEW]], [[PROPOSED_ENTITY_RELATIONSHIPS]], [[PROFILE_DATA_ISOLATION]], [[DATABASE_MIGRATION_STRATEGY]], [[HISTORICAL_DATA_INTEGRITY]] |
| **Security & Backups** | `sqlite3mc` evaluation, Keystore/Keychain wrapping, threat model, AEAD/Argon2id backups | [[ENCRYPTION_ARCHITECTURE]], [[KEY_MANAGEMENT_ARCHITECTURE]], [[LOCAL_SECURITY_THREAT_MODEL]], [[SECURE_BACKUP_ARCHITECTURE]] |
| **Smart Import** | 12-step local untrusted-file parsing & draft approval pipeline | [[SMART_IMPORT_ARCHITECTURE]] |
| **Analytics & Reports** | Dynamic/cached aggregation, daily/weekly/monthly, PDF & CSV exports | [[ANALYTICS_ARCHITECTURE]] |
| **Offline & Network** | Offline guarantees, OS-service boundaries, zero-backend posture | [[OFFLINE_FIRST_ARCHITECTURE]], [[LOCAL_DATA_FLOW]], [[NETWORK_INDEPENDENCE]] |
| **Platform Integration** | Android & iOS differences, widgets, notifications, lifecycle | [[ANDROID_PLATFORM_ARCHITECTURE]], [[IOS_PLATFORM_ARCHITECTURE]], [[PLATFORM_INTEGRATION]] |
| **Quality & Verification** | Test pyramid, offline/security/migration/a11y testing | [[ARCHITECTURE_TESTING_STRATEGY]] |

## Core Constraints

- **No mandatory internet:** Core workflows never fail offline.
- **Profile isolation:** Private data never crosses profile boundaries.
- **Health safety:** Rest days are honored; unsafe habits are never rewarded.
- **Windows build constraint:** iOS native builds, `WidgetKit`, signing, and App Store validation require macOS/Xcode access or macOS CI.

## Related Documents

- [[TECHNOLOGY_STACK]]
- [[ARCHITECTURE_REVIEW]]
- [[ADR_INDEX]]
