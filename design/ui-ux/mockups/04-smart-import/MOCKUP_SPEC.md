---
title: Mockup Spec — Smart Plan Import (S-15 to S-21)
project: ASCEND
status: Proposed
created: 2026-12-25
tags: [ascend, mockups, milestone-9]
---

# 04 — Smart Plan Import High-Fidelity Mockup Spec (`S-15`–`S-21`)

- **Design Rule:** **Zero glass blur** (`T-6` opaque focus flow) — dense editing and uncertainty warnings demand maximum contrast!
- **Badge Color Coding (Color + Icon + Text):**
  - `ON-DEVICE` → `status.info` shield/lock icon + pill
  - `EXTRACTED` → neutral `surface.elevated` pill
  - `SUGGESTED` → violet outline (`accent.secondary`)
  - `NEEDS REVIEW` / `UNKNOWN` / `LOW OCR CONFIDENCE` → `status.warning` triangle icon + amber tonal tint (`#FBBF24` dark / `#B45309` light)
- **Screens:** `S-15` Hub & format chips (`TXT`/`CSV`/`XLSX`/`DOCX`/`PDF`/`JPG`/`PNG`), `S-16` Stepper + page-by-page OCR determinate bar + Cancel, `S-17` Filterable draft checklist (`All` / `Needs review` / `Skipped`), `S-18` Raw snippet box + editable nullable fields, `S-19` Side-by-side conflict radio cards, `S-20` Read-only schedule preview + `Approve & Save Locally`, `S-21` Calm success / error recovery summary.
- **Ref:** [[smart-import-user-flow]] · [[02-home-and-smart-import]]
