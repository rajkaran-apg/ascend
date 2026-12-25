---
title: Token Reference
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - tokens
  - milestone-7
---

# ASCEND — Token Reference (Quick Lookup)

> Canonical specs: [[color-system]] · [[typography-system]] · [[design-tokens]].

## Core Color Tokens (Dark / Light)
- `bg.base`: `#070C1A` / `#F6F8FC`
- `surface.primary`: `#0B132B` / `#FFFFFF`
- `surface.elevated`: `#131D3A` / `#EEF2F7`
- `surface.highest`: `#1B2748` / `#E2E8F0`
- `surface.glass`: `#131D3A @ 82%` / `#FFFFFF @ 86%` *(opaque fallback: `surface.elevated`)*
- `border.subtle`: `#253252` / `#D5DEEA` *(decorative only)*
- `border.strong`: `#4F6286` *(3.00:1)* / `#6B7C93` *(4.26:1)* *(interactive inputs/focus)*
- `text.primary`: `#F1F5F9` / `#0F172A`
- `text.secondary`: `#B3C0D4` / `#475569`
- `text.muted`: `#8FA1BC` / `#64748B` (`#5B6B82` on `elevated`)
- `accent.primary`: `#60A5FA` / `#1D4ED8` (`onPrimary`: `#070C1A` / `#FFFFFF`)
- `accent.secondary`: `#A78BFA` / `#6D28D9` (`onSecondary`: `#070C1A` / `#FFFFFF`)
- `status.success`: `#34D399` / `#047857`
- `status.warning`: `#FBBF24` / `#B45309`
- `status.error`: `#FCA5A5` / `#B91C1C`
- `status.info`: `#38BDF8` / `#0369A1`
- `status.restDay`: `#94A3B8` / `#475569`

## Scale Summary
- **Spacing (`4 dp` grid):** `0, 4, 8, 12, 16, 20, 24, 32, 40, 48`
- **Radii:** `xs 6` · `sm 10` · `md 14` · `lg 18` · `xl 24` · `full 999`
- **Icons:** `xs 14` · `sm 18` · `md 22` · `lg 24` · `xl 40`
- **Motion:** `instant 0 ms` · `fast 120 ms` · `standard 220 ms` · `emphasized 320 ms` · `calm 450 ms`
- **Sizes:** Touch min `48×48 dp` · Button `52 dp` · Input `52 dp` · Bottom nav `68 dp` · App bar `56 dp`
- **Breakpoints:** Compact `< 600 dp` · Medium `600–839 dp` · Expanded `≥ 840 dp`
- **Fonts (SIL OFL 1.1):** `Plus Jakarta Sans` (display/headings) + `Inter` (body/UI/tabular stats) + optional `Noto Sans Devanagari`
