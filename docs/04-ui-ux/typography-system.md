---
title: ASCEND Typography System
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

# ASCEND — Typography System

## Purpose

Defines ASCEND's readable, offline-bundled, openly licensed typography system tailored for ages **12–65**, dense workout/nutrition numbers, and future multilingual support.

## Recommended Font Families (Verified SIL OFL 1.1)

| Role | Font Family | License | Why Chosen | Offline Bundling Note |
| :--- | :--- | :--- | :--- | :--- |
| **Display & Headings** | **Plus Jakarta Sans** | SIL Open Font License 1.1 | Modern geometric character, warm & athletic without looking harsh | Bundle `SemiBold` (600) & `Bold` (700) locally in `assets/fonts/` |
| **UI & Body Copy** | **Inter** | SIL Open Font License 1.1 | Tall x-height, crisp screen legibility at small sizes, built-in `tabular-nums` | Bundle `Regular` (400), `Medium` (500), `SemiBold` (600) locally |
| **Numeric / Timers (Optional Alt)** | **Inter** (`FontFeature.tabularFigures()`) or **JetBrains Mono** | SIL OFL 1.1 | Prevents jitter in workout rest timers, set weights, macro tables, and rankings | Prefer `Inter` tabular figures first to save bundle size; add `JetBrains Mono` only if needed |
| **Devanagari / Hindi Fallback** *(If localized — `OTD-018`)* | **Noto Sans Devanagari** | SIL OFL 1.1 | Harmonious pairing for Hindi/Hinglish text & PDF exports | Bundle **only** if/when Devanagari localization is enabled (`OTD-010`) |

> **Zero Remote Font Fetching:** Never use runtime `google_fonts` downloads (violates offline-first & privacy posture). Every selected `.ttf`/`.otf` ships bundled locally with its `OFL.txt` license file inside OSS attributions.

## Type Scale (Logical Pixels / `sp` before OS scaling)

| Token | Family | Size | Weight | Line Height | Letter Spacing | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `type.displayHero` | Plus Jakarta Sans | `32` | `700` | `1.15` | `-0.5` | Brand hero, key milestone headline |
| `type.displayStat` | Inter *(tabular)* | `30` | `700` | `1.10` | `-0.4` | Big daily metric (e.g., `2,150 ml`, `01:30` timer) |
| `type.screenTitle` | Plus Jakarta Sans | `24` | `700` | `1.20` | `-0.3` | Top-level screen header |
| `type.sectionHeading` | Plus Jakarta Sans | `18` | `600` | `1.30` | `-0.1` | Card group headings, modal titles |
| `type.cardTitle` | Inter | `16` | `600` | `1.35` | `0.0` | Meal/workout/achievement card titles |
| `type.bodyLarge` | Inter | `16` | `400` | `1.50` | `0.0` | Primary readable body copy, reflections |
| `type.bodyMedium` | Inter | `14` | `400` | `1.50` | `0.0` | Secondary descriptions, notes, list rows |
| `type.labelLarge` | Inter | `14` | `600` | `1.25` | `0.1` | Primary/secondary button text, tab labels |
| `type.labelMedium` | Inter | `12` | `600` | `1.25` | `0.2` | Chips, status badges, calendar weekday headers |
| `type.caption` | Inter | `12` | `400` | `1.35` | `0.1` | Timestamps, helper notes *(minimum body floor — avoid `< 11 sp`!)* |
| `type.statCompact` | Inter *(tabular)* | `18` | `700` | `1.15` | `-0.2` | Macro cells (`P 142 g`), set weights, rank score |

## Dynamic Text Scaling & Localization Rules

- **Never hard-lock font sizes** with `MediaQuery.noTextScaling` — honor OS `TextScaler` / Dynamic Type across all screens.
- Design layouts to stay usable up to **`2.0×` system text scale** (allow cards to grow vertically, wrap text gracefully, switch 2-column metric rows to 1-column stack when wide text demands it).
- Plan for **~30% horizontal text expansion** for future translated languages (avoid fixed-width pill buttons or tight 1-line truncated labels).
- Always use `tabularFigures()` on live rest timers, macro summaries, workout weight columns, and Local League point tables so numbers align vertically and never jitter.

## Related Documents

- [[design-tokens]]
- [[color-system]]
- [[accessibility-guidelines]]
- [[TOKEN_REFERENCE]]
- [[15-localization-and-i18n|Localization Rules]]
