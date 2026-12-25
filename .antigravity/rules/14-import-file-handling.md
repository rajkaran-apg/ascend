---
title: Rule — Import File Handling (Smart Import)
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 14 — Import File Handling (Smart Import)

- Process every imported file (`PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, `PNG` — per approved rollout tier) **100% locally on-device**. Never upload user files to cloud AI or external servers.
- Treat every imported file as **untrusted input**: enforce file-type verification, file-size limits, archive-expansion limits (zip-bomb protection for DOCX/XLSX), and memory/time bounds inside a background worker/isolate.
- Parse strictly into **editable review drafts** — never mutate live nutrition, workout, or calendar tables directly.
- Highlight uncertain, incomplete, ambiguous, duplicate, or conflicting extracted items clearly.
- **Never silently invent** calories, macros, quantities, units, exercises, sets, reps, weights, or schedules.
- Require explicit user review and approval before committing drafts atomically to the active profile.
- Neutralize formula-injection prefixes (`=`, `+`, `-`, `@`) when re-exporting user/imported text into CSV files.
- Delete temporary working copies on both approval and cancellation.
