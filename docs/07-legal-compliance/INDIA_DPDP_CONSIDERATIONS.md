---
title: India DPDP Considerations
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - legal
---

# India DPDP Considerations

> [!warning] Planning Document — Not Legal Advice
> This document outlines planning topics related to India's **Digital Personal Data Protection Act, 2023 (DPDP Act)** and associated rules. It is **not** legal advice or a claim of compliance. **Qualified legal review is required** to confirm current rules, effective dates, exemptions, and obligations before launch.

## Purpose

Highlights design questions raised by India's DPDP framework given ASCEND's offline-first architecture and target age range (~12–65).

## Key Planning Topics (All Require Legal Review)

| Topic | Relevance to ASCEND | Status |
| :--- | :--- | :--- |
| **Applicability to On-Device Apps** | Confirm whether strictly local, on-device storage with zero developer servers/access makes the developer a *Data Fiduciary* or falls outside specific digital processing obligations | Legal Review Required |
| **Notice & Language** | Clear, plain-language privacy notice explaining what stays on-device, what happens on export/share, and whether notices must be available in scheduled Indian languages alongside English | Legal Review Required |
| **Consent Model** | If applicable, verify how free, specific, informed, unambiguous consent and withdrawal apply without mandatory accounts | Legal Review Required |
| **Children's Data (Under 18)** | DPDP defines a child as under 18 and imposes verifiable parental consent requirements and restrictions on tracking/behavioral monitoring/targeted advertising/detrimental processing. ASCEND already excludes ads/tracking by default, but counsel must assess applicability to local profiles aged 12–17 | Legal Review Required |
| **No Tracking / Behavioral Monitoring** | ASCEND's confirmed ban on ads, behavioral analytics SDKs, and cloud profiling aligns strongly with youth-safe design — must still be verified across all dependencies | Legal Review Required |
| **Data Principal Rights** | Local edit, export, and delete controls support access/correction/erasure concepts; confirm whether a grievance contact mechanism is still required | Legal Review Required |
| **Future Cloud Features** | Any future optional sync, cloud backup, or support form would significantly expand DPDP compliance obligations and must trigger a fresh legal review | Legal Review Required |

## Related Documents

- [[LEGAL_REQUIREMENTS]]
- [[CHILD_SAFETY_REQUIREMENTS]]
- [[PRIVACY_POLICY_REQUIREMENTS]]
- [[PRIVACY_BY_DESIGN]]

## Open Questions

- Has the latest status of DPDP Rules and exemptions for offline-only apps been reviewed by counsel?
- Does offering a profile setup screen that collects age/date of birth trigger verifiable parental consent obligations even without cloud transmission?
- Should ASCEND avoid collecting exact birth dates and instead use optional non-identifying preferences until counsel advises?
