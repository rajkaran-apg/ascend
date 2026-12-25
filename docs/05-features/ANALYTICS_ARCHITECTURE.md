---
title: Analytics and Reporting Architecture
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

# Analytics and Reporting Architecture

## Purpose

Defines the local data aggregation, calculation transparency, caching, and offline **PDF / CSV export** architecture (`ADR-012`) for daily, weekly, monthly, pillar-specific, and combined reports.

## Supported Report Matrix

| Granularity | Pillar Reports | Combined Report |
| :--- | :--- | :--- |
| **Daily** | Nutrition, Hydration, Workouts, Sleep & Recovery | Daily summary (opt-in reflection excluded by default) |
| **Weekly** | Nutrition, Hydration, Workouts, Sleep & Recovery | Weekly discipline & adherence summary |
| **Monthly** | Nutrition, Hydration, Workouts, Sleep & Recovery | **Combined Monthly Report** (all pillars + rest days + achievements + trends) |

## Aggregation & Date-Boundary Rules

1. **Authoritative raw rows:** Aggregations read directly from raw tables (`consumed_meal_items`, `hydration_entries`, `workout_sessions/sets`, `sleep_records`, `recovery_records`, `rest_day_entries`) scoped to `activeProfileId`.
2. **Date boundaries & time zones:**
   - Every log carries `local_date_key` (`YYYY-MM-DD`). Reports slice strictly on `[startDateKey, endDateKey]` inclusive — immune to DST shifts and later travel!
   - **Week start day:** Configurable preference (default Monday, `ISO-8601` week definition — documented openly).
   - **Overnight sleep:** Attributed to wake-up `local_date_key` by default.
3. **Missing vs. Zero honesty:**
   - Unlogged days are excluded from *average intake / average sleep* denominators (or shown clearly as `N logged of M days`), never averaged in as `0`!
   - Unknown nutrient columns (`NULL`) are reported with completeness notes (*"e.g., 2 items missing fiber"*).
4. **Derived calculations (transparent pure Dart formulas in `domain/`):**
   - Nutrition: planned vs. actual totals, macro split percentages (only when calories/macros present).
   - Hydration: actual intake vs. effective-dated target; adherence capped at 100% (never celebrates excessive consumption).
   - Workouts: session count, completed sets/reps/volume (canonical `kg` converted for display), rest days shown distinctly.
   - Sleep & Recovery: average duration & average subjective rating (never sleep stages!).
5. **Historical edits & caching policy:**
   - **Dynamic computation first** via indexed SQLite queries (expected sub-100 ms on mobile datasets).
   - Do **not** introduce persistent summary cache tables prematurely. If profiling on multi-year synthetic data shows slow monthly queries, add an invalidated cache tagged with `(profile_id, period_key, data_revision)` cleared atomically on any edit in that period.

## Export & Native Sharing Pipeline

```mermaid
flowchart LR
    Config["User Picks Report Type, Period & Format"] --> Preview["In-App Preview Summary\n(Reflections Excluded by Default)"]
    Preview --> Agg["Pure Dart Aggregator\n(Active profile_id)"]
    Agg --> RenderPDF["PDF Renderer (pdf, Apache-2.0)\nClean Printable Light Theme + Disclaimer Footer"]
    Agg --> RenderCSV["CSV Writer (csv, MIT)\nFormula-Injection Escaped"]
    RenderPDF --> Temp["App-Private Temp File"]
    RenderCSV --> Temp
    Temp --> Action["User Action:\nPreview/Print (printing) · Save (file_picker) · Share (share_plus)"]
    Action --> Clean["Temp File Cleanup"]
```

- **PDF rules:** Always render printable high-contrast **light background** regardless of app dark mode; bundle licensed fonts (include Devanagari/Unicode coverage if localized — `OTD-010`); include concise non-medical disclaimer footer and *"Self-reported local data"* note.
- **CSV rules:** RFC 4180 UTF-8 (with optional BOM evaluation for Excel compatibility); neutralize cells starting with `=`, `+`, `-`, `@`, tab, or CR to mitigate spreadsheet formula injection; include explicit column units (`kcal`, `g`, `ml`, `kg`, `min`).
- **Privacy default:** Private `daily_reflections` text is **excluded by default** from all combined exports unless the user explicitly toggles it on per export.

## Related Documents

- [[ANALYTICS_AND_REPORTS]]
- [[HISTORICAL_DATA_INTEGRITY]]
- [[LOCAL_DATA_FLOW]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]
- [[ADR-012-pdf-csv-reporting]]
