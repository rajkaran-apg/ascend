---
title: Chart Visualization Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - charts
  - milestone-9
---

# Chart & Data Visualization Specification

## Purpose

Establishes an honest, accessible, visually calm chart design language for `fl_chart` (MIT) across **Nutrition**, **Hydration**, **Workouts**, **Sleep**, **Recovery**, **Discipline**, and **Daily/Weekly/Monthly Reports**.

## Chart Type Selection

| Metric | Recommended Chart | Visual Rules |
| :--- | :--- | :--- |
| **Nutrition Trends** | Dual bar (Actual solid vs. Planned dashed outline) or Macro stacked horizontal bar | Always label units (`kcal`, `g`); distinguish unknown `NULL` entries with hatching/`—` footnote |
| **Hydration Trends** | Vertical rounded bars w/ subtle horizontal `Goal` dashed line | Bar visual clamps/dims gently past goal line — **never spikes aggressively or celebrates excess!** |
| **Workout Progress** | Line chart w/ distinct point markers (`circle`, `diamond`) | Y-axis shows unit (`kg`/`lb`/`reps`/`sec`); **do not crop Y-axis deceptively** to exaggerate tiny gains |
| **Sleep Duration** | Vertical bars w/ optional target band (`7–9h` user-configured) | **Missing nights = empty gap** (never `0h`!). Zero sleep-stage stacked bars! |
| **Subjective Recovery** | Clean dot/line series on fixed **`1–5` scale** | Y-axis labeled with words (`Low`, `Fair`, `Good`, `High`) alongside numbers |
| **Discipline Consistency** | Stacked summary bar (`Balanced`, `Partial`, `Rest Days`) | Rest days displayed positively in `status.restDay`, never grouped with missed/unlogged |
| **Period Comparison** | Side-by-side muted vs. accent bars | Label explicitly: *"Descriptive comparison — not causation"* |

## Color & Accessibility Palette (`fl_chart`)
- **Series 1 (Primary/Actual):** Dark `#60A5FA` · Light `#1D4ED8` *(solid)*
- **Series 2 (Planned/Comparison):** Dark `#A78BFA` · Light `#6D28D9` *(dashed line or outlined bar)*
- **Series 3 (Hydration/Info):** Dark `#38BDF8` · Light `#0369A1`
- **Series 4 (Balanced/Complete):** Dark `#34D399` · Light `#047857`
- **Rest Day:** Dark `#94A3B8` · Light `#475569` *(subtle stripe/icon in legend)*
- **Gridlines:** `1 dp` dashed `border.subtle` (`#253252` dark / `#D5DEEA` light).
- **Axes/Labels:** Minimum `11–12 sp`, tabular numerals, crisp contrast (`text.secondary`/`text.muted`).

## Mandatory Honest & Accessible Features
1. **Honest Scales:** Bar charts always start at **`0`**. Line charts include clear padded bounds and visible Y-axis ticks.
2. **Tooltips on Tap/Focus:** Show exact date, metric value, unit, and `Self-reported` / `Partial` tag when applicable.
3. **Always Include `View data as table` Toggle:** Compact accessible table directly below/inside chart card for `TalkBack`/`VoiceOver` and older readers.
4. **Empty State:** Fewer than 2 logged points → calm graphic placeholder (*"Log 2 days to unlock this trend chart."*), never blank axes.
5. **PDF Export:** Always uses crisp printable **Light theme** palette on `#FFFFFF` page.

## Related Documents
- [[ANALYTICS_ARCHITECTURE]] · [[reports-and-analytics-wireframes]] · [[accessibility-guidelines]]
