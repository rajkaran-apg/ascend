---
title: Reports and Analytics Wireframes
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - reports
  - analytics
  - milestone-8
---

# Reports & Analytics Wireframes (`S-49`, `S-54`)

## Purpose

Defines offline analytics views, accessible charts, **local PDF/CSV report generation**, and optional user-initiated sharing aligned with [[ANALYTICS_ARCHITECTURE]].

## Insights Hub (`S-49`)
- Clean entry cards: **Reports & Export** (`S-54`), **Achievements** (`S-50`), **Local League (`LOCAL`)** (`S-52`), plus concise quick snapshots (last 7 days consistency, latest completed report count).

## Reports & Analytics Builder (`S-54`)
1. **Header Controls:** Profile chip (locked to active profile; switch via `S-10` if viewing another), **Period Selector** (`Daily`, `Weekly`, `Monthly`, custom range proposed), **Date Navigator** (`< December 2026 >`).
2. **Report Type Tabs / Chips:** `Combined Monthly` (or Combined period), `Nutrition`, `Hydration`, `Workouts`, `Sleep & Recovery`, `Discipline & Consistency`, plus subtle `Compare to previous period` toggle (labeled clearly as **descriptive comparison, not causation!**).
3. **Accessible Summary & Chart Block:**
   - Honest completeness note (*"Logged 24 of 31 days — missing days excluded from averages"*).
   - High-contrast chart with shapes/labels alongside colors + **missing-day gaps** (never fake `0`!).
   - Expandable **`View data as table`** button for screen readers & older adults!
   - Non-medical disclaimer caption below charts.
4. **Export & Share Action Panel:**
   - Format choice: **`PDF (Printable Light Paper)`** or **`CSV (Spreadsheet Safe)`**.
   - Privacy toggle: *Include private daily reflections* (**`OFF` by default** — clearly warns before turning on!).
   - Buttons: **Preview & Export** (determinate progress if multi-page) → **Save to Device** (`file_picker`) or **Share** (`share_plus`, explicit user action only!).

## Low-Fidelity Wireframe
See `design/ui-ux/wireframes/05-insights-settings-states.md` (`S-49`, `S-54`).

## Related Documents
- [[ANALYTICS_AND_REPORTS]]
- [[ANALYTICS_ARCHITECTURE]]
- [[accessibility-guidelines]]
- [[05-insights-settings-states]]
