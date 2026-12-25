---
title: Testing Strategy
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
---

# Testing Strategy

## Purpose

Defines ASCEND's planned quality assurance pyramid and testing practices before code implementation begins. No automated tests exist yet because Step 2 is documentation only.

## Planned Test Pyramid

```mermaid
flowchart TB
    Manual["Exploratory, Accessibility & Real-Device Testing"]
    Sec["Security, Encryption & Offline Audit"]
    Int["Integration & End-to-End Flows"]
    Wid["Widget & Theme / Scaling Tests"]
    Unit["Unit Tests (Domain Rules, Calculations, Parsers)"]

    Unit --> Wid --> Int --> Sec --> Manual
```

## Test Layers & Focus Areas

| Layer | Directory (`app/mobile/`) | Focus | Guide |
| :--- | :--- | :--- | :--- |
| **Unit Tests** | `test/unit/` | Nutrition math, historical recalculations, safe hydration caps, deterministic ranking/tie-breakers, Smart Import parsers, validation | [[UNIT_TESTING]] |
| **Widget Tests** | `test/widget/` | Dark/light themes, text scaling, screen-reader semantics, empty/error states, planned vs. actual cues | [[WIDGET_TESTING]] |
| **Integration Tests** | `test/integration/`, `integration_test/` | Encrypted DB round-trips, migrations, multi-profile isolation/deletion, backup/restore, PDF/CSV exports | [[INTEGRATION_TESTING]] |
| **Offline Tests** | Device / airplane-mode suite | Full journey verification with Wi-Fi and cellular disabled | [[OFFLINE_TESTING]] |
| **Security Tests** | Targeted checks + audits | Key handling, encryption verification, malformed Smart Import files, network egress check, leakage checks | [[SECURITY_TESTING]] |

## Quality Principles (Proposed)

- Test **edge cases first** where user trust or safety matters most: historical edits, missing/partial nutrition values, rest-day streak logic, ranking tie-breakers, corrupt backups, and cross-profile isolation.
- Run fast unit and widget tests automatically on every future pull request.
- Validate on real mid-range Android and iOS devices before releases (not only emulators/simulators).

## Related Documents

- [[QUALITY_CHECKLIST]]
- [[RELEASE_CHECKLIST]]
- [[NON_FUNCTIONAL_REQUIREMENTS]]

## Open Questions

- Should code coverage targets be enforced specifically on pure domain logic (e.g., scoring, recalculation, tie-breakers, parsers)?
- Which fixture datasets (including malformed import samples) should be curated under `app/mobile/test/fixtures/`?
