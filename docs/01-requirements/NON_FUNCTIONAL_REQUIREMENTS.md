---
title: Non-Functional Requirements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - requirements
---

# Non-Functional Requirements

## Purpose

Defines quality attributes (`NFR-*`) covering privacy, security, reliability, performance, accessibility, maintainability, and compliance planning.

## Non-Functional Requirements Catalog

| ID | Category | Requirement | Status |
| :--- | :--- | :--- | :--- |
| `NFR-001` | **Offline Reliability** | Core functionality must run with zero network connectivity and never crash on offline state. | Confirmed |
| `NFR-002` | **Privacy** | No mandatory cloud backend, online AI service, ad SDK, or third-party analytics SDK by default. | Confirmed |
| `NFR-003` | **Data Protection** | Local database must use a maintained encryption solution with keys protected by Android Keystore / Apple Keychain. | Confirmed (implementation Proposed) |
| `NFR-004` | **Backup Security** | Exported backup files must be encrypted and integrity-checked before restore commits changes. | Confirmed |
| `NFR-005` | **Data Integrity** | Historical edits must recalculate derived aggregates/reports atomically and consistently. | Confirmed |
| `NFR-006` | **Determinism** | Local league rankings and tie-breakers must produce identical results given identical inputs. | Confirmed |
| `NFR-007` | **Accessibility** | Usable by ages ~12–65: readable font scaling, sufficient contrast, clear touch targets, screen-reader labels, and non-color-only cues. | Confirmed |
| `NFR-008` | **Theme Support** | Complete dark and light theme parity across screens, charts, dialogs, and widgets. | Confirmed |
| `NFR-009` | **Performance** | Smooth UI rendering, responsive logging interactions, and bounded memory usage during large report or Smart Import operations. Numeric budgets TBD. | Proposed |
| `NFR-010` | **Platform Support** | Single shared codebase targeting supported Android and iOS releases (minimum OS versions TBD). | Proposed |
| `NFR-011` | **Maintainability** | Modular feature-first Clean Architecture with documented ADRs and automated unit/widget/integration tests. | Proposed |
| `NFR-012` | **Battery & Notifications** | Local notifications and home-screen widget refreshes must respect OS power-saving constraints without excessive background polling. | Proposed |
| `NFR-013` | **Legal / Safety Readiness** | Legal, privacy, child-safety, health disclaimer, and IP requirements must be reviewed by qualified professionals before public release. | Confirmed |
| `NFR-014` | **Graceful Error Handling** | File import failures, low storage, denied permissions, and corrupt backups must display clear recovery guidance without losing existing data. | Confirmed |

## Pending Quantitative Targets (Open)

Numeric thresholds are intentionally left unset until validated through prototyping and profiling:
- Minimum supported Android API level and iOS version.
- Target cold-start time and frame-budget thresholds on mid-range devices.
- Maximum supported Smart Import file size and page count before showing warnings or chunked processing.
- Maximum backup archive size and encryption/decryption duration target.

## Related Documents

- [[FUNCTIONAL_REQUIREMENTS]]
- [[ARCHITECTURE_PRINCIPLES]]
- [[DATA_ENCRYPTION]]
- [[ACCESSIBILITY_REQUIREMENTS]]
- [[TESTING_STRATEGY]]

## Open Questions

- Which reference mid-range Android and iOS devices will serve as baseline performance benchmarks?
- What is the target maximum app binary size (especially if local OCR models or rich character assets are bundled)?
