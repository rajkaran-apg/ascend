---
title: Smart Import Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
  - architecture
  - step-4
---

# Smart Import Architecture

## Purpose

Defines ASCEND's **100% local, zero-cloud, untrusted-input-safe** Smart Plan Import pipeline (`ADR-010`) covering `PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, and `PNG`.

> **Honesty Rule:** No online LLM/AI service is assumed, and **no offline generative AI claims** are made unless a specific bundled model is later selected and benchmarked. Parsing uses deterministic local extractors, structured rules, and optional bundled on-device OCR — it will **not** be 100% accurate on arbitrary layouts, which is why **mandatory draft review** is an architectural requirement.

## Per-Format Local Extraction Matrix

| Format | Rollout Tier (Proposed) | Local Extraction Method | License / Trade-Off Notes | Main Failure Modes |
| :--- | :--- | :--- | :--- | :--- |
| **`TXT`** | Tier 1 (MVP) | Pure Dart UTF-8 reader + section/line rule parser | Zero extra dependency | Freeform prose ambiguity, unknown units |
| **`CSV`** | Tier 1 (MVP) | `csv` (MIT) + header mapping + template support | Tiny footprint, deterministic | Missing headers, decimal locale commas, wrong encodings |
| **`XLSX`** | Tier 2 | `excel` (MIT) + `archive` (Apache-2.0) | Check zip-bomb expansion limits before reading | Merged cells, formulas (read cached values, never evaluate!), multi-sheet ambiguity |
| **`DOCX`** | Tier 2 | `archive` (Apache-2.0) + XML parser (`word/document.xml`) | Lightweight open-source XML extraction; avoid proprietary libs | Complex nested tables, embedded images (ignored or flagged) |
| **`PDF` (text-based)** | Tier 2 | Evaluate `pdfrx` (MIT, PDFium) or local text extractor | Avoid `syncfusion_flutter_pdf` proprietary EULA unless licensed | Multi-column reading order, tables without clear delimiters, password-protected PDFs |
| **`JPG` / `PNG`** | Tier 3 | On-device OCR (`google_mlkit_text_recognition` **bundled model**, or native iOS Vision evaluation) | Wrapper is MIT; Google ML Kit SDK terms + ~4 MB/script/arch size + Play Services telemetry check required | Blur, skewed photos, handwriting, low-contrast tables, unit misreads (`g` vs `8`) |
| **`PDF` (scanned)** | Tier 3 | Render page to bounded bitmap → run local OCR engine | High RAM/CPU — process **one page at a time** in isolate! | Slow on low-end devices, large page counts, misread digits |

## The 12-Stage Local Import Pipeline

```mermaid
flowchart TB
    S1["1. File Selection (file_picker / Photo Picker)"] --> S2["2. File Validation (Exist, Readable, Not Empty)"]
    S2 --> S3["3. File Type Detection (Magic Bytes + Extension)"]
    S3 --> S4["4. Size & Safety Limits (Max Size, Zip Ratio, Page Cap)"]
    S4 --> S5["5. Local Text Extraction (Isolate)"]
    S5 --> S6["6. Local OCR (Images / Scanned PDFs Only, Page-by-Page)"]
    S6 --> S7["7. Structured Rule-Based Extraction (Meals / Workouts)"]
    S7 --> S8["8. Confidence & Uncertainty Tagging"]
    S8 --> S9["9. Domain Validation (Units, Negative Values, Missing Macros)"]
    S9 --> S10["10. User Review UI (Editable ImportReviewItems)"]
    S10 --> S11["11. Explicit Approval (Per-Item / Batch)"]
    S11 --> S12["12. Atomic Save to Target Feature Contract + Temp Cleanup"]
```

### Key Stage Rules
- **Stage 3 (Magic bytes):** Never trust file extensions alone (e.g., an executable renamed `.csv` or non-ZIP renamed `.docx`).
- **Stage 4 (Initial safety caps — tune in Step 5):** Reject/warn on oversized files (e.g., candidate starting bounds: `TXT`/`CSV` ≤ 5 MB, `DOCX`/`XLSX` ≤ 15 MB with strict decompression ratio cap, `PDF` ≤ 25 MB / bounded page count, `JPG`/`PNG` ≤ 15 MB + downscale huge dimensions before OCR).
- **Stage 7 (Zero silent invention):** If calories, protein, carbs, sets, reps, or weights are missing or unparseable, leave them **`NULL` (Unknown)** — **never** fill `0` or guess!
- **Stage 8 (Uncertainty & Conflict UI):** Every `ImportReviewItem` carries structured flags:
  - `MISSING_REQUIRED` (blocks approval until fixed or discarded)
  - `UNKNOWN_UNIT` / `AMBIGUOUS_VALUE`
  - `LOW_OCR_CONFIDENCE`
  - `DUPLICATE_EXISTING_PLAN` / `CONFLICTING_SCHEDULE`
  - `UNMATCHED_FOOD_OR_EXERCISE` (offers *Map to catalog*, *Create custom*, or *Keep as freeform*)
- **Stage 10–12 (Draft isolation):** Unapproved drafts live strictly in `import_jobs` + `import_review_items`. They **never** affect active meal plans, workouts, reports, calendar, or Local League until Stage 12 commits via the target feature's domain writer contract. Raw temp file copies are deleted on both approval and cancellation.

## Related Documents

- [[SMART_IMPORT]]
- [[LOCAL_DATA_FLOW]]
- [[PROPOSED_ENTITY_RELATIONSHIPS]]
- [[LOCAL_SECURITY_THREAT_MODEL]]
- [[ADR-010-smart-import-processing]]
