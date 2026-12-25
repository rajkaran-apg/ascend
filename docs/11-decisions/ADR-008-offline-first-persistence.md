---
title: "ADR-008: Offline-First Persistence and Zero-Backend Baseline"
project: ASCEND
status: Accepted
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
---

# ADR-008: Offline-First Persistence and Zero-Backend Baseline

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-008` |
| **Status** | **Accepted** |
| **Date** | `2026-12-25` |
| **Deciders** | Project Owner / Principal Software Architect |
| **Related Docs** | [[OFFLINE_FIRST_ARCHITECTURE]], [[NETWORK_INDEPENDENCE]], [[LOCAL_DATA_FLOW]] |

## Context

ASCEND's defining product promise is privacy-first, offline-first personal discipline with no mandatory email/phone registration, cloud database, online AI, ads, or behavioral analytics SDKs.

## Requirements

- 100% of core user journeys operate in Airplane Mode.
- Local device storage is the authoritative source of truth.
- Zero background data uploads or third-party tracking SDKs by default.
- External data sharing is explicit and user-initiated.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Pure Offline-First Local Authority** | Maximum privacy, zero server cost/downtime, instant gym/offline speed, simpler DPDP footprint | No cross-device auto-sync or global live leaderboards |
| **Cloud-First with Offline Cache** | Cross-device sync, global leaderboards | Violates core privacy/zero-backend product mandate; adds auth, cloud costs, outage modes, and major compliance scope |

## Evaluation Criteria

Direct alignment with confirmed product vision, privacy commitment, reliability, and legal simplicity.

## Decision

Adopt **offline-first local persistence with zero mandatory backend** as ASCEND's baseline architecture. Local League rankings are strictly on-device and labeled **Local**. Any future opt-in cloud sync requires a brand-new ADR, security review, privacy policy update, and legal review.

## Consequences

- **Positive:** Complete user data ownership, zero server operating cost, predictable offline UX.
- **Negative / Trade-offs:** Cross-device recovery relies on user-initiated encrypted backups (`.ascendbak`); no global leaderboards.

## Risks

- Data loss if users never create backups (mitigated by clear onboarding/Settings reminders and easy encrypted backup flow).

## Open Questions

- Should release Android builds strip `android.permission.INTERNET` entirely (`OTD-006`)?

## References

- `docs/02-architecture/OFFLINE_FIRST_ARCHITECTURE.md`
- `docs/02-architecture/NETWORK_INDEPENDENCE.md`
