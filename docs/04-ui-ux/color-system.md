---
title: ASCEND Color System
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - ui-ux
  - milestone-7
---

# ASCEND — Color System

## Purpose

Establishes ASCEND's semantic, contrast-verified color system for **Dark** and **Light** themes. All contrast ratios below were **mathematically calculated** against WCAG 2.1 relative luminance formulas on `2026-12-25`.

> **Alignment Note:** This refines Step 6's provisional `app/mobile/lib/app/theme/app_colors.dart` (preserving its navy/electric-blue/violet identity while adding full semantic, rest-day, glass, gradient, and AA-verified border tokens). **No Dart files were modified in Milestone 7.**

## 1. Primitive Palette (Reference Only — Never Reference Directly in Screens)

| Family | Key Swatches |
| :--- | :--- |
| **Navy / Dark Neutrals** | `navy-950 #070C1A` · `navy-900 #0B132B` · `navy-850 #131D3A` · `navy-800 #1B2748` · `navy-700 #253252` · `navy-500 #52668B` |
| **Cool Light Neutrals** | `slate-50 #F6F8FC` · `white #FFFFFF` · `slate-100 #EEF2F7` · `slate-200 #D5DEEA` · `slate-400 #6B7C93` · `slate-500 #64748B` · `slate-600 #475569` · `slate-900 #0F172A` |
| **Electric Blue (Primary)** | `blue-700 #1D4ED8` · `blue-600 #2563EB` · `blue-400 #60A5FA` · `blue-200 #BFDBFE` |
| **Violet (Secondary)** | `violet-700 #6D28D9` · `violet-600 #7C3AED` · `violet-400 #A78BFA` · `violet-200 #DDD6FE` |
| **Semantic Hues** | Emerald (`#047857` / `#34D399`) · Amber (`#B45309` / `#FBBF24`) · Crimson (`#B91C1C` / `#FCA5A5`) · Sky (`#0369A1` / `#38BDF8`) · Calm Slate (`#475569` / `#94A3B8`) |

## 2. Semantic Token Mapping (Dark vs. Light)

| Semantic Token | Dark Theme | Light Theme | Purpose |
| :--- | :--- | :--- | :--- |
| `bg.base` | `#070C1A` | `#F6F8FC` | Root scaffold background |
| `surface.primary` | `#0B132B` | `#FFFFFF` | Primary cards, list containers, sheets |
| `surface.elevated` | `#131D3A` | `#EEF2F7` | Nested cards, chips, selected rows, glass fallback |
| `surface.highest` | `#1B2748` | `#E2E8F0` | Pressed/hover containers, track backgrounds |
| `surface.glass` | `#131D3A` @ `82%` | `#FFFFFF` @ `86%` | Restrained floating glass (nav bar, hero card, sheet) |
| `border.subtle` | `#253252` | `#D5DEEA` | Decorative card outlines & dividers (non-interactive) |
| `border.strong` | `#4F6286` *(3.00:1)* | `#6B7C93` *(4.26:1)* | Interactive input borders, focus rings, outlines |
| `text.primary` | `#F1F5F9` | `#0F172A` | Titles, main copy, primary metrics |
| `text.secondary` | `#B3C0D4` | `#475569` | Descriptions, subtitles, labels |
| `text.muted` | `#8FA1BC` | `#64748B` (`#5B6B82` on `elevated`) | Captions, timestamps, helper text |
| `accent.primary` | `#60A5FA` | `#1D4ED8` | Primary CTAs, active nav, focus, progress rings |
| `accent.onPrimary` | `#070C1A` | `#FFFFFF` | Text/icons on `accent.primary` |
| `accent.primaryContainer` | `#172554` | `#DBEAFE` | Soft active pills, selected calendar ring fill |
| `accent.secondary` | `#A78BFA` | `#6D28D9` | Secondary highlights, milestones, insights, reflection accent |
| `accent.onSecondary` | `#070C1A` | `#FFFFFF` | Text/icons on `accent.secondary` |
| `status.success` | `#34D399` | `#047857` | Completed targets (balanced, never excess!) |
| `status.warning` | `#FBBF24` | `#B45309` | Smart Import uncertainty, partial data, goal caution |
| `status.error` | `#FCA5A5` | `#B91C1C` | Validation errors, destructive actions, failed imports |
| `status.info` | `#38BDF8` | `#0369A1` | Hydration accents, informational notices, Local League label |
| `status.restDay` | `#94A3B8` | `#475569` | Planned rest / recovery day (calm & dignified — **never red!**) |
| `status.planned` | `#A78BFA` (dashed/outline) | `#6D28D9` (dashed/outline) | Planned meal/workout target |
| `status.actual` | `#60A5FA` (solid fill) | `#1D4ED8` (solid fill) | Actual logged record |
| `state.disabledFg` | `#F1F5F9` @ `38%` | `#0F172A` @ `38%` | Disabled text/icons |
| `state.disabledBg` | `#1B2748` @ `60%` | `#E2E8F0` @ `70%` | Disabled buttons/inputs |

## 3. Verified WCAG 2.1 Contrast Ratios

| Pair | Dark Ratio | Light Ratio | Benchmark |
| :--- | :--- | :--- | :--- |
| `text.primary` on `bg.base` | **17.81:1** | **16.79:1** | AA / AAA text |
| `text.primary` on `surface.primary` | **16.78:1** | **17.85:1** | AA / AAA text |
| `text.primary` on `surface.elevated` | **15.16:1** | **15.88:1** | AA / AAA text |
| `text.secondary` on `surface.primary` | **9.99:1** | **7.58:1** | AA / AAA text |
| `text.muted` on `surface.primary` | **7.00:1** | **4.76:1** | AA text (`≥ 4.5:1`) |
| `text.muted` on `surface.elevated` | **6.32:1** | **4.83:1** (`#5B6B82`) | AA text (`≥ 4.5:1`) |
| `accent.primary` on `surface.primary` | **7.23:1** | **6.70:1** | AA text |
| `accent.onPrimary` on `accent.primary` | **7.67:1** | **6.70:1** | AA text |
| `accent.secondary` on `surface.primary` | **6.76:1** | **7.10:1** | AA text |
| `accent.onSecondary` on `accent.secondary` | **7.17:1** | **7.10:1** | AA text |
| `status.success` on `surface.primary` | **9.56:1** | **5.48:1** | AA text |
| `status.warning` on `surface.primary` | **11.01:1** | **5.02:1** | AA text |
| `status.error` on `surface.primary` | **9.69:1** | **6.47:1** | AA text |
| `status.info` on `surface.primary` | **8.58:1** | **5.93:1** | AA text |
| `status.restDay` on `surface.primary` | **7.17:1** | **7.58:1** | AA text |
| `border.strong` on `surface.primary` | **3.00:1** | **4.26:1** | AA UI (`≥ 3.0:1`) |

*Note:* `border.subtle` (`#253252` in Dark, `1.45:1`) is strictly for decorative card borders and hairline dividers — **never** use it as the sole outline of an interactive input or focus state.

## 4. Brand Gradients (Use Sparingly)

| Token | Stops | Usage |
| :--- | :--- | :--- |
| `gradient.ascendHero` | `#2563EB` → `#7C3AED` (135°) | App icon, primary hero accent ring, subtle milestone highlight — **not** behind body text! |
| `gradient.darkGlassSheen` | `#FFFFFF` @ `10%` → `#FFFFFF` @ `2%` (160°) | Crisp top-edge highlight on dark floating glass surfaces |
| `gradient.lightGlassSheen` | `#FFFFFF` @ `92%` → `#EEF2F7` @ `78%` (160°) | Crisp top-edge sheen on light floating glass surfaces |

## 5. PDF Export Override

Printable PDF reports (`docs/05-features/ANALYTICS_ARCHITECTURE.md`) **always** map to a high-contrast Light-paper palette (`#FFFFFF` page, `#0F172A` text, `#1D4ED8` / `#475569` accents) regardless of active app theme.

## Related Documents

- [[design-tokens]]
- [[THEME_SPECIFICATIONS]]
- [[accessibility-guidelines]]
- [[brand-identity]]
