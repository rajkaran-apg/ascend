---
title: Rule — Localization and Internationalization
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 15 — Localization and Internationalization *(Provisional)*

> **Provisional:** Launch language scope (`OTD-018`) is not finalized yet (English-first vs. multilingual such as Hindi/Hinglish).

- Keep user-facing UI strings cleanly externalizable rather than hardcoded deep inside business/domain logic.
- Format dates, times, numbers, and units (`metric`/`imperial`) using locale-aware helpers while storing canonical values in the database.
- Account for text expansion across languages so buttons, tabs, calendar chips, and cards do not clip or overflow.
- When generating local PDF reports, verify that bundled fonts support every enabled script (e.g., Devanagari if Hindi is enabled) — see `OTD-010`.
- Keep plain-language health disclaimers, privacy notices, and error messages clear and culturally appropriate for the target region.
