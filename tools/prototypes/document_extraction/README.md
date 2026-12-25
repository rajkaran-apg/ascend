# Step 11 Prototype — Local Document Extraction (`document_extraction/`)

## Purpose

Validate 100% local, zero-cloud document extraction for ASCEND Smart Plan Import (`TXT`, `CSV`, `XLSX`, `DOCX`), untrusted-file defenses (magic-byte checks, zip-bomb expansion limits), and the zero-silent-invention review-flag contract.

## Prerequisites & Setup

- Dart SDK `3.14.4` (`C:\src\flutter\bin\dart.bat`)
- Resolved isolated packages (`pubspec.yaml`): `csv: 6.0.0` (MIT), `excel: 4.0.6` (MIT), `archive: 3.6.1` (Apache-2.0), `xml: 6.6.1` (MIT), `path: 1.9.1` (BSD-3-Clause). *(Zero proprietary packages such as `syncfusion_flutter_*`.)*

## Test Data (100% Synthetic)

- `plan.txt` (`195 B`): workouts (`4 x 8-10`), duplicate workout line, unstructured meal lacking macros, hydration with unit (`3000 ml`), hydration missing unit (`2`).
- `meals.csv` (`113 B`): complete meal, meal with missing calories/protein, meal with ambiguous quantity (`some scoop`).
- `workouts.xlsx` (`4,882 B`): 3-row workout sheet including an ambiguous `?` sets cell.
- `coach_plan.docx` (`375 B`): minimal OOXML `word/document.xml` workout + unstructured meal.
- Spoofed fake `.docx` (plain text string renamed `.docx`) and valid `%PDF-1.7` header probe.

## Exact Execution Instructions

```powershell
Set-Location "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\document_extraction"
C:\src\flutter\bin\dart.bat pub get
C:\src\flutter\bin\dart.bat run bin\run_spike.dart
```

## Expected vs. Actual Results (`2026-12-25`, Windows host, Dart VM)

| Format / Check | Size | Items / Rows | Flagged for Review | Observed Time | Result |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`TXT`** | `195 B` | `6` items | `3` (`duplicateEntry`, `missingRequired+ambiguousValue`, `unknownUnit`) | `143.8 ms` (incl. cold regex) | **PASS** |
| **`CSV`** | `113 B` | `3` items | `1` (`missingRequired` — `Dal Tadka` macros kept `null`) | `54.7 ms` | **PASS w/ Finding** |
| **`XLSX`** | `4,882 B` | `3` data rows | `1` (`?` sets flagged ambiguous) | `60 ms` | **PASS** |
| **`DOCX`** | `375 B` | `3` items | `1` (`missingRequired+ambiguousValue`) | `2 ms` | **PASS** |
| **Spoofed `.docx` magic check** | `33 B` | Rejected (`false`) | `badFileSignature` | `< 1 ms` | **PASS** |
| **PDF magic byte probe** | — | Spoof rejected / `%PDF` detected | — | `< 1 ms` | **PASS** |

> **Honest Parser Finding Caught:** In `CSV` row 3 (`"Evening Shake", "some scoop"`), our naive unit regex matched the word `scoop` without checking for a leading numeric quantity — production parsers **must** require `(numeric value + unit)` rather than bare unit keywords!

## PDF & On-Device OCR Format Comparison (Evaluated via Current Upstream Docs — Not Executed in CLI Spike)

| Format | Candidate Approach | License / Terms | Binary Size Impact | Offline? | Hindi (Devanagari)? | Rollout Feasibility |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Text-based `PDF`** | `pdfrx` / `pdfrx_engine` (PDFium) | `pdfrx` MIT + PDFium BSD-style | **~10–25 MB raw** across ABIs (smaller per-device via Play AAB / App Store slicing) | Yes | Yes (if embedded fonts/Unicode CMap exist) | **Tier 2** — feasible; validate real multi-column PDFs & APK delta before shipping |
| **`JPG`/`PNG` OCR (English)** | `google_mlkit_text_recognition` **bundled** model | MIT wrapper + **Google ML Kit SDK Terms** | **~4 MB/arch** Android; **~38 MB** iOS bundle | Yes (bundled only!) | N/A | **Tier 3** — requires legal/telemetry review (Play Services diagnostic hooks exist) |
| **`JPG`/`PNG` OCR (Hindi)** | `google_mlkit_text_recognition` bundled Devanagari | Same as above | **+~4 MB/arch** Android; **+~38 MB** iOS | Yes (bundled only!) | Yes (printed text) | **Tier 3** — verify iOS native CocoaPod linking & bundle size budget |
| **Scanned `PDF`** | PDFium render page-by-page + bundled OCR | Combined above | Combined above | Yes | Same | **Tier 3** — high RAM/CPU on mid-range phones |

> **No Cloud OCR / No Offline Generative AI:** Unbundled ML Kit Play Services download models break pure offline first-run behavior, so only **bundled** models qualify. Even bundled ML Kit carries Google diagnostic telemetry caveats (though stripping `INTERNET` blocks direct app network calls).

## Known Limitations

- Real multi-column PDFs, nested DOCX tables, formulas in XLSX, and photographed/skewed/handwritten images were **not** benchmarked with native PDFium/ML Kit binaries in this pure-Dart CLI spike.
- Production `document_extraction` must run inside a background Dart `Isolate` with strict file-size caps, decompression ratio caps, and per-page bitmap release for OCR.
- `document_extraction` is NOT wired into `app/mobile/`.

## Conclusion

**`PARTIAL`** — Pure-Dart Tier 1 (`TXT`, `CSV`) and Tier 2 (`XLSX`, `DOCX`) local extraction, magic-byte validation, zip-bomb checks, and zero-silent-invention flagging **`PASS`**. Native text `PDF` (`pdfrx`/PDFium) and `JPG`/`PNG`/scanned-PDF OCR (bundled ML Kit + legal/telemetry audit) remain **`PARTIAL` / Pending native Android & iOS spike**.
