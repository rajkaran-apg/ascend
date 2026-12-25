---
title: "ADR-012: Local PDF and CSV Reporting"
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - adr
  - architecture
  - features
---

# ADR-012: Local PDF and CSV Reporting

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-012` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval |
| **Related Docs** | [[ANALYTICS_ARCHITECTURE]], [[ANALYTICS_AND_REPORTS]], [[TECHNOLOGY_STACK]] |

## Context

Users need daily, weekly, monthly, pillar-specific, and combined monthly reports generated locally as **PDF** and **CSV**, with optional user-initiated printing and sharing.

## Requirements

- 100% offline local generation.
- Permissive open-source licensing.
- Printable clean light-background PDFs with non-medical disclaimers.
- CSV formula-injection neutralization and explicit units.
- Private reflections **excluded by default**.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **`pdf` (Apache-2.0) + `printing` (Apache-2.0) + `csv` (MIT) + `share_plus` (BSD-3-Clause)** | Fully open source, pure Dart PDF/CSV generation, offline preview/print/share | Must bundle Unicode TTF fonts manually (size impact if Devanagari added) |
| **`syncfusion_flutter_pdf`** | Rich PDF layout widgets | Proprietary EULA / Community revenue cap |
| **Server-side PDF generation** | Powerful HTML/CSS rendering | **Rejected:** violates offline-first & privacy commitments |

## Evaluation Criteria

Permissive licenses, offline reliability, script/font support, memory usage on monthly reports, and maintenance.

## Decision

**Proposed:** Adopt **`pdf` + `printing` + `csv` + `share_plus`**, running heavy multi-page rendering inside a background isolate with temp-file cleanup after save/share.

## Consequences

- **Positive:** Reliable offline reports with clean licensing and explicit user-initiated share boundary.
- **Negative / Trade-offs:** Custom PDF layouts take more Dart widget code than HTML templates; font bundling adds modest binary size.

## Risks

- Missing glyphs for non-Latin scripts unless matching fonts are bundled (`OTD-010`).

## Open Questions

- Which exact Unicode fonts will be bundled (Latin-only vs. Latin + Devanagari)?
- Confirm optional Excel UTF-8 BOM preference for CSV exports.

## References

- https://pub.dev/packages/pdf
- https://pub.dev/packages/printing
- https://pub.dev/packages/csv
- https://pub.dev/packages/share_plus
