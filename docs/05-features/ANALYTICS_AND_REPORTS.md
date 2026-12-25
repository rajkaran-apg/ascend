---
title: Analytics and Reports
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Analytics and Reports

## Purpose

Defines requirements for offline analytics views and locally generated **PDF** and **CSV** reports with optional user-initiated sharing.

## Confirmed Requirements

- **Time granularities:** Support **daily**, **weekly**, and **monthly** analytics.
- **Report categories:** Provide separate views/reports for:
  - Nutrition
  - Hydration
  - Workouts
  - Sleep & Recovery
  - Combined Overview
- **Local export formats:** Generate **PDF** and **CSV** files strictly on-device.
- **Optional native sharing:** External sharing happens solely through explicit user action via the OS share sheet.
- **Historical accuracy:** Editing any past record (nutrition, hydration, workout, sleep) must recalculate affected reports accurately.
- **Honest labeling:** Distinguish planned vs. actual metrics, mark incomplete/unlogged days clearly (never silently treat missing data as `0` intake/sleep), and include non-medical disclaimer notes on generated reports.

## Proposed Capabilities

- Interactive in-app summary cards and accessible charts (with text/table fallback for screen readers).
- Printable, clean light-background PDF layouts (independent of app dark mode).
- CSV exports with safe escaping/formula-injection mitigation (prefix/sanitize dangerous leading characters `=`, `+`, `-`, `@` if needed for spreadsheet safety).
- Explicit toggle before including private reflection notes in PDF/CSV exports (**default: excluded**).
- Clear preview showing profile alias, report type, date range, and format prior to export/share.

## Related Documents

- [[DATA_FLOW]]
- [[NUTRITION]]
- [[HYDRATION]]
- [[WORKOUTS]]
- [[SLEEP_AND_RECOVERY]]
- [[TECHNOLOGY_STACK]]

## Open Questions

- Should custom arbitrary date ranges (e.g., 90 days or training block) be supported alongside daily/weekly/monthly?
- Which PDF fonts must be bundled to cleanly render Unicode characters (e.g., non-Latin scripts/Devanagari) offline?
- Should CSV export produce one file per pillar or a bundled multi-file archive?
