---
title: Theme Specifications
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - themes
  - milestone-7
---

# ASCEND — Theme Specifications

> Full color & WCAG audit: [[color-system]]. Principles & liquid-glass limits: [[design-principles]].

## Supported Theme Modes
1. **System (Default):** Follows OS Dark/Light appearance automatically.
2. **Dark Theme:** Deep Navy foundation (`#070C1A` / `#0B132B` / `#131D3A`), `#60A5FA` Electric Blue primary, `#A78BFA` Violet secondary.
3. **Light Theme:** Cool Slate-White foundation (`#F6F8FC` / `#FFFFFF` / `#EEF2F7`), `#1D4ED8` Electric Blue primary, `#6D28D9` Violet secondary.
4. **Reduced Transparency / High Contrast Override:** Replaces `surface.glass` translucent blur with opaque `surface.elevated` + `border.strong` outline.
5. **Printable PDF Override:** Always uses high-contrast Light-paper styling (`#FFFFFF` background, `#0F172A` text) regardless of active app theme.

## Flutter `ColorScheme` & `ThemeExtension` Mapping Plan (Future Implementation)
- Map primary/secondary/surface/onSurface/error/outline directly to Material 3 `ColorScheme`.
- Place custom semantic tokens (`surfaceGlass`, `borderSubtle`, `borderStrong`, `textMuted`, `statusSuccess`, `statusWarning`, `statusInfo`, `statusRestDay`, `statusPlanned`, `statusActual`) in a single immutable `AscendThemeColors extends ThemeExtension<AscendThemeColors>`.
- Keep theme switching reactive via Riverpod (`themeModeProvider`) without app restart.
- Open decision: global device theme preference vs. per-profile theme override (tracked in [[DESIGN_SYSTEM_INDEX]]).
