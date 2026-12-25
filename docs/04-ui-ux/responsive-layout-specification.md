---
title: Responsive Layout Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - responsive
  - milestone-9
---

# Responsive Layout Specification

## Purpose

Defines fluid layout rules ensuring ASCEND adapts gracefully across small/standard/large Android phones, varied iPhones, display cutouts, landscape mode, keyboard overlays, and **`2.0×` dynamic text scaling** without hardcoded overflow traps.

## Device & Breakpoint Matrix

| Class | Width Range | Example Devices | Gutter & Max Width | Navigation | Grid Columns |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Small Phone** | `320–359 dp` | Compact Android phones, older SE-class iPhones | `12–16 dp` | Floating bottom bar (tight icon/label spacing, `11 sp` floor) | `1` column; hero ring shrinks `88 → 72 dp`; quick-actions scroll horizontally |
| **Standard Phone** | `360–411 dp` | Standard Android, iPhone 14/15/16 | `16 dp` | Floating bottom bar (`68 dp`) | `1` column (2-col compact badges/achievements only if text scale `≤ 1.3×`) |
| **Large Phone** | `412–599 dp` | Plus/Pro Max/Ultra phones | `20 dp` (`maxW 560`) | Floating bottom bar (`68 dp`) | `1–2` balanced KPI pairs |
| **Tablet / Foldable** | `600–839 dp` | Unfolded foldables, small tablets | `24 dp` (`maxW 840`) | Adaptive left **`NavigationRail`** (`80 dp`) | `2` columns for cards/achievements/reports |
| **Expanded Tablet** | `≥ 840 dp` | Large tablets, landscape split | `32 dp` (`maxW 960`) | Extended **`NavigationRail`** (`220 dp`) | `2–3` columns (forms stay centered `maxW 640`!) |

## Specific Adaptation Rules
1. **No fixed card heights for text containers:** Use `minHeight` + flexible padding so multi-line translations and **`2.0×` text scaling** grow vertically cleanly.
2. **Dynamic font-scale reflow:** At `TextScaler ≥ 1.4×`, automatically switch 2-column metric/achievement grids to `1` column, stack hero ring *above* text instead of side-by-side, and wrap button labels cleanly.
3. **Display cutouts, notches & gesture bars:** Wrap root headers, floating nav, bottom sheets, and full-screen workout/import controls with `SafeArea` / `MediaQuery.paddingOf(context)`. Never place touch controls behind Dynamic Island, punch-hole cameras, or home-indicator bars.
4. **Landscape orientation:** Portrait-first on phones (`S-38` active workout, `S-47` calendar, and `S-54` wide charts support landscape cleanly by using scrollable layouts + side-by-side chart/table where height is tight).
5. **Keyboard handling:** Every form/editor uses `SingleChildScrollView` + `resizeToAvoidBottomInset: true`; bottom sheets apply `EdgeInsets.only(bottom: viewInsets.bottom)`; hide floating bottom nav whenever keyboard is visible.
6. **Zero hardcoded screen-width math:** Prefer `LayoutBuilder`, `ConstrainedBox`, `Expanded`/`Flexible`, and `Wrap`.

## Related Documents
- [[design-tokens]] · [[high-fidelity-ui-overview]] · [[accessibility-guidelines]] · [[flutter-ui-handoff]]
