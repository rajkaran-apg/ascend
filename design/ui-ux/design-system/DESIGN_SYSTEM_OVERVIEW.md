---
title: Design System Overview
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - milestone-7
---

# ASCEND — Design System Overview

## Purpose

Central entry point inside `design/ui-ux/design-system/` linking all brand, token, theme, component, accessibility, motion, and Flutter-readiness specifications.

## Architecture Compatibility

- Maps directly onto Flutter `3.50.4` (`package:material_ui/material_ui.dart`) using Material 3 `ThemeData`, `ColorScheme`, `TextTheme`, and small typed `ThemeExtension` classes (`AscendSemanticColors`, `AscendRadii`, `AscendSpacing`) — **zero extra styling packages required**.
- Strictly offline-first: fonts bundled locally in `assets/fonts/` (no runtime `google_fonts` fetching).
- Preserves existing Step 6 foundation theme files (`app/mobile/lib/app/theme/{app_colors,app_theme,app_typography}.dart`) — upgrade to full Milestone 7 tokens only after owner approval in a future implementation milestone.

## Documents in This Design System

| Area | Local Summary | Canonical Spec (`docs/04-ui-ux/`) |
| :--- | :--- | :--- |
| **Brand Identity** | [[BRAND_IDENTITY_REFERENCE]] | [[brand-identity]] |
| **Design Principles & Liquid Glass** | This doc | [[design-principles]] |
| **Tokens (Color, Type, Space, Motion)** | [[TOKEN_REFERENCE]] | [[color-system]] · [[typography-system]] · [[design-tokens]] |
| **Themes (Dark / Light / PDF / Fallback)** | [[THEME_SPECIFICATIONS]] | [[color-system]] · [[THEME_SYSTEM]] |
| **Components** | [[COMPONENT_SPECIFICATIONS]] | [[component-library-specification]] |
| **Navigation & Hierarchy** | — | [[navigation-design]] |
| **Accessibility** | — | [[accessibility-guidelines]] |
| **Motion** | — | [[motion-and-animation-guidelines]] |
| **Characters & Icon** | [[LOGO_CONCEPT]] · [[APP_ICON_CONCEPT]] | [[mascot-and-character-direction]] · [[app-icon-and-logo-brief]] |

## Obsidian Index
- [[DESIGN_SYSTEM_INDEX]] · [[ASCEND_DASHBOARD]]
