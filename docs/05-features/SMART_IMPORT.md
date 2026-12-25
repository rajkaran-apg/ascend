---
title: Smart Import
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Smart Import

## Purpose

Defines requirements for **Smart Plan Import** — letting users bring their own workout and nutrition plans into ASCEND from local files **without uploading private files to any cloud AI service**.

## Confirmed Requirements

- **100% local processing:** Files are parsed entirely on the device. Never upload user documents, screenshots, or PDFs to cloud APIs or external AI services.
- **Potential supported formats:** `PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, and `PNG` *(format rollout phasing is an open decision — see [[PROJECT_SCOPE]])*.
- **Draft-first workflow:** Always extract imported information into **editable drafts**, never straight into active plans or logs.
- **Explicit user review & approval:** Users must review, edit, discard, and explicitly approve imported records before committing.
- **Highlight uncertainty & conflicts:** Visually flag ambiguous quantities, missing units, unrecognized exercises, duplicate meal names, conflicting schedules, or low-confidence OCR text.
- **Zero silent invention:** Never silently fabricate calories, macros, exercises, sets, reps, weights, or schedules to fill gaps.

## Proposed Processing Pipeline

```mermaid
flowchart LR
    Pick["Pick Local File"] --> Validate["Validate Type, Size & Integrity"]
    Validate --> Extract["On-Device Text / Table / OCR Extraction"]
    Extract --> Structure["Local Rule-Based Parser & Normalizer"]
    Structure --> Draft["Editable Draft + Warning Flags"]
    Draft --> User["User Edits & Approves"]
    User --> Save["Atomic Commit to Active Profile"]
```

## Format Phasing Suggestion (Proposed — Not Finalized)

| Tier | Formats | Notes |
| :--- | :--- | :--- |
| **Tier 1 (Simpler / Deterministic)** | `TXT`, `CSV` | Smallest risk, zero OCR model size, clear templates available |
| **Tier 2 (Document / Spreadsheet)** | `XLSX`, `DOCX`, text-based `PDF` | Needs reliable Dart/native local parsing packages; watch complex merged tables |
| **Tier 3 (Image / Scanned)** | `JPG`, `PNG`, scanned `PDF` | Requires on-device OCR; evaluate model size, accuracy, licensing & memory |

## Security & Robustness Considerations

- Treat all imported files as **untrusted input** (protect against malformed archives, zip bombs in DOCX/XLSX, oversized images/PDFs, formula injection on CSV re-export).
- Process heavy files inside background workers/isolates with clear cancel/progress controls.
- Delete temporary working copies after approval or cancellation.

## Related Documents

- [[DATA_FLOW]]
- [[TECHNOLOGY_STACK]]
- [[DATA_MODEL_REQUIREMENTS]]
- [[THREAT_MODEL]]
- [[OPEN_TECHNICAL_DECISIONS]]

## Open Questions

- Which exact tiers/formats must ship in v1.0 vs. subsequent updates?
- Should ASCEND provide downloadable sample CSV/TXT plan templates to help users import cleanly?
- Which on-device OCR engine satisfies license, offline accuracy, and app-size constraints?
