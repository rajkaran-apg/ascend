---
title: Architecture Index
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - obsidian
  - architecture
  - step-4
---

# Architecture Index

## Purpose

Central Obsidian index for ASCEND's complete Step 4 technical architecture, database design, security architecture, testing architecture, and formal ADRs.

## Core Architecture Docs (`docs/02-architecture/`)
- [[SYSTEM_ARCHITECTURE]] — High-level client-only offline system diagram
- [[TECHNOLOGY_STACK]] — Verified technology decision matrix & licenses
- [[APPLICATION_ARCHITECTURE]] — Pragmatic feature-first Clean Architecture
- [[FEATURE_MODULE_BOUNDARIES]] — All 16 logical modules, ownership & contracts
- [[DEPENDENCY_RULES]] — Permitted layer/cross-feature dependency directions
- [[ERROR_HANDLING_ARCHITECTURE]] — Typed `AppFailure` hierarchy & fail-closed rules
- [[STATE_MANAGEMENT_ARCHITECTURE]] — Riverpod profile-scoped state & invalidation
- [[NAVIGATION_ARCHITECTURE]] — GoRouter routes, guards & zero-PII URIs
- [[OFFLINE_FIRST_ARCHITECTURE]] — Offline vs. OS-dependent vs. future online
- [[LOCAL_DATA_FLOW]] — Mutation, recalculation, switch, import & export flows
- [[NETWORK_INDEPENDENCE]] — Zero backend, zero hidden egress, manifest checks
- [[ANDROID_PLATFORM_ARCHITECTURE]] — Android constraints, Keystore, alarms, Auto Backup
- [[IOS_PLATFORM_ARCHITECTURE]] — iOS constraints, Keychain, 64-notif limit, WidgetKit, macOS/Xcode
- [[PLATFORM_INTEGRATION]] — Shared Flutter vs. native adapter boundaries
- [[ARCHITECTURE_PRINCIPLES]] — Engineering principles
- [[ARCHITECTURE_REVIEW]] — Step 4 consistency review

## Database Architecture (`docs/03-database/`)
- [[DATABASE_OVERVIEW]] · [[PROPOSED_ENTITY_RELATIONSHIPS]] · [[DATA_MODEL_REQUIREMENTS]]
- [[PROFILE_DATA_ISOLATION]] · [[DATABASE_MIGRATION_STRATEGY]] · [[HISTORICAL_DATA_INTEGRITY]]
- [[LOCAL_DATA_SECURITY]] · [[BACKUP_AND_RESTORE]]

## Security & Privacy Architecture (`docs/06-security-privacy/`)
- [[ENCRYPTION_ARCHITECTURE]] · [[KEY_MANAGEMENT_ARCHITECTURE]] · [[LOCAL_SECURITY_THREAT_MODEL]] · [[SECURE_BACKUP_ARCHITECTURE]]
- [[PRIVACY_BY_DESIGN]] · [[DATA_ENCRYPTION]] · [[LOCAL_STORAGE_SECURITY]] · [[PERMISSIONS]] · [[THREAT_MODEL]] · [[SECURITY_REVIEW_CHECKLIST]]

## Feature Architecture (`docs/05-features/`)
- [[SMART_IMPORT_ARCHITECTURE]] — 12-stage local untrusted-file parsing pipeline
- [[ANALYTICS_ARCHITECTURE]] — Daily/weekly/monthly aggregation, PDF/CSV & sharing

## Testing & Decisions
- [[ARCHITECTURE_TESTING_STRATEGY]] — 14-category testing plan & mandatory gates
- [[ADR_INDEX]] — 15 formal ADRs (`3` Accepted, `12` Proposed)
- [[OPEN_TECHNICAL_DECISIONS]]

## Related Notes

- [[ASCEND_DASHBOARD]]
- [[DECISION_LOG]]
- [[RESEARCH_INDEX]]
