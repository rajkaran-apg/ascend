---
title: "ADR-010: Smart Import Local Processing Pipeline"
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

# ADR-010: Smart Import Local Processing Pipeline

| Field | Value |
| :--- | :--- |
| **ADR ID** | `ADR-010` |
| **Status** | **Proposed** |
| **Date** | `2026-12-25` |
| **Deciders** | Pending Owner Approval & OCR/PDF Spike |
| **Related Docs** | [[SMART_IMPORT_ARCHITECTURE]], [[SMART_IMPORT]], [[TECHNOLOGY_STACK]] |

## Context

Users should import workout and nutrition plans from local files (`PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, `PNG`) **without uploading private files to any cloud AI service**.

## Requirements

- 100% local on-device extraction.
- Untrusted-input validation (magic bytes, size/zip-bomb/page caps, isolate execution).
- Draft-first editable review with explicit uncertainty/conflict warnings.
- Zero silent invention of missing nutrition or workout values.
- Permissive licensing avoiding proprietary EULA traps.

## Alternatives Considered

| Option | Pros | Cons |
| :--- | :--- | :--- |
| **Phased Pure-Dart Parsers (`TXT`/`CSV` → `XLSX`/`DOCX`/text `PDF`) + Optional Bundled On-Device OCR (`google_mlkit_text_recognition`)** | Zero cloud uploads, honest incremental delivery, open-source core (`csv`, `excel`, `archive`, `pdfrx`) | OCR adds ~4 MB/script/arch; Google ML Kit SDK terms/telemetry must be reviewed; layout edge cases remain imperfect |
| **Cloud AI / LLM Document Parsing** | High accuracy on messy layouts | **Rejected:** violates privacy & offline-first commitments |
| **Bundled On-Device LLM** | Flexible extraction | Huge binary size (hundreds of MB–GB), high RAM/battery, hallucination risk (dangerous for macros/plans!) |
| **`syncfusion_flutter_pdf`** | Feature-rich Dart PDF API | Proprietary EULA / Community License revenue cap |

## Evaluation Criteria

Offline privacy, accuracy honesty, bundle size, licensing, security against malformed files, and maintainability.

## Decision

**Proposed:** Phased local 12-stage pipeline (`file_picker` + `csv` + `excel` + `archive` + XML DOCX + evaluate `pdfrx` MIT + evaluate bundled `google_mlkit_text_recognition` or native iOS Vision for Tier 3 OCR). Every extracted item lands in `import_jobs` / `import_review_items` for explicit user approval.

## Consequences

- **Positive:** Private files never leave the device; drafts prevent accidental bad plans.
- **Negative / Trade-offs:** Complex layouts/scans require manual draft edits; Tier 3 OCR size & SDK terms need verification before bundling.

## Risks

- Google ML Kit binary SDK policy/telemetry concerns; PDF reading-order errors; zip-bomb archive inputs.

## Open Questions

- Approve Tier 1 (`TXT`/`CSV`) for MVP and Tier 2/3 for later releases?
- Approve `google_mlkit_text_recognition` bundled model after SDK privacy review, or evaluate platform-native OCR (e.g., Apple Vision / Android alternative)?

## References

- `docs/05-features/SMART_IMPORT_ARCHITECTURE.md`
- https://pub.dev/packages/file_picker
- https://pub.dev/packages/pdfrx
- https://pub.dev/packages/google_mlkit_text_recognition
