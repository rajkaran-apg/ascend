---
title: Smart Import User Flow
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - smart-import
  - milestone-8
---

# Smart Plan Import User Flow

## Purpose

Defines the complete, **100% local**, draft-first UX for importing workout and nutrition plans from user-selected files (`PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, `PNG` — phasing per `ADR-010`), covering `S-15`–`S-21`.

## Master Smart Import Flow Diagram

```mermaid
flowchart TB
    S15["S-15 Smart Import Hub\n(Supported Formats + ON-DEVICE Badge)"] --> Pick["Select Local File\n(OS File / Photo Picker)"]
    Pick --> Val{"Validate File\n(Type / Magic Bytes / Size / Ratio)"}
    Val -- Invalid --> Err["S-21 Error Recovery\n(Clear Reason · Existing Plans Untouched)"]
    Val -- Valid --> Branch{"Text-Based or\nScanned / Image?"}
    Branch -- Text/Table --> TextEx["S-16 Text Extraction Progress\n(TXT / CSV / XLSX / DOCX / text PDF)"]
    Branch -- Image/Scan --> OcrEx["S-16 On-Device OCR Progress\n(Page-by-Page · Low-Confidence Notice)"]
    TextEx --> S17["S-17 Extracted Draft Review\n(Plan Type · Flagged Uncertainties)"]
    OcrEx --> S17
    S17 --> S18["S-18 Edit / Reject Individual Items\n(Extracted Fact vs. Unknown)"]
    S18 --> Dup{"Duplicates or\nConflicts Found?"}
    Dup -- Yes --> S19["S-19 Conflict Resolution\n(Keep Existing / Replace / Add Copy)"]
    Dup -- No --> S20["S-20 Schedule Preview & Approval"]
    S19 --> S20
    S20 -- Approve --> Save["Atomic Local Save → View Imported Plan"]
    S20 -- Cancel --> Cancel["Confirm Discard Draft\n(Temp Files Deleted · Live Plans Safe)"]
```

## Separate Flows: Text-Based vs. Scanned / Image Documents

| Aspect | Text-Based (`TXT`, `CSV`, `XLSX`, `DOCX`, text `PDF`) | Scanned / Image (`JPG`, `PNG`, scanned `PDF`) |
| :--- | :--- | :--- |
| **User notice before processing** | Fast local structure detection | Explains OCR runs locally, may misread handwriting/blurry tables, requires careful review |
| **Progress display (`S-16`)** | Indeterminate/step bar (*Reading → Structuring → Checking*) | **Page-by-page progress** (*Page 2 of 6*) + **Cancel** button |
| **Uncertainty warnings (`S-17`)** | Missing headers, unknown units, skipped formulas | Adds **`LOW OCR CONFIDENCE`** pill + highlights suspect digits (e.g., `80g` vs `B0g`) |
| **Empty/blurry result** | Explains unreadable/password-protected file | Suggests clearer photo, cropping, or switching to CSV/TXT template |

## Critical Trust & Safety Rules
1. **100% local processing:** Clear `Processed on this device — never uploaded` notice on `S-15` and `S-16`.
2. **Never silently invent values:** Missing calories, macros, sets, reps, weights, or schedules display explicitly as **`Unknown — enter or leave blank`**, never auto-filled with `0` or guesses!
3. **Facts vs. Suggestions:** Extracted text appears verbatim as `Extracted`; any normalized unit suggestion (e.g., *interpreted `"tbsp"` as `15 ml`*) is visually labeled `Suggested — verify`.
4. **Per-item control:** Users can edit, keep, or reject **every single item** before approval.
5. **Non-destructive cancel:** Cancelling at any step deletes the temporary working copy and leaves existing meal/workout plans 100% untouched.

## Related Documents
- [[SMART_IMPORT]]
- [[SMART_IMPORT_ARCHITECTURE]]
- [[02-home-and-smart-import]]
- [[system-states-and-error-flows]]
