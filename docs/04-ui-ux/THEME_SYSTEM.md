---
title: Theme System
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - ui-ux
---

# Theme System

## Purpose

Defines the proposed architecture and rules for ASCEND's dark/light theme system and liquid-glass-inspired surface tokens. Specific hex values and font families are **not finalized yet**.

## Core Requirements (Confirmed)

- Full **dark theme** and **light theme** parity (plus follow-system option).
- Care-driven **liquid-glass-inspired** visual language: subtle translucent surfaces, crisp inner/outer borders, and restrained backdrop blur where supported and legible.
- High readability and accessibility for ages ~12–65 — contrast always overrides translucency aesthetics.

## Proposed Semantic Token Layers

Instead of scattering raw colors inside screens, use three conceptual token layers:

1. **Primitive tokens:** Neutral scale, brand accent candidates, semantic hues (success, caution, alert, info, rest-day neutral).
2. **Semantic tokens:** `surfaceBase`, `surfaceElevated`, `surfaceGlass`, `borderSubtle`, `textPrimary`, `textSecondary`, `textMuted`, `accentPrimary`, `statusPlanned`, `statusActual`, `statusRestDay`, `statusWarning`.
3. **Component tokens:** Card surfaces, chart palettes, bottom sheets, buttons, navigation bar, widget surfaces, and PDF light-paper export styles.

## Liquid-Glass Guardrails (Proposed)

- Never place low-contrast text over variable/busy artwork or noisy blur layers.
- Provide an opaque/high-contrast fallback surface when **Reduced Transparency** or **High Contrast** OS settings are active (and on low-end GPUs where heavy blur causes jank).
- Keep PDF reports optimized for clean light/printable legibility rather than translucent screen effects.
- Ensure charts remain legible for common color-vision deficiencies (combine shapes, strokes, or labels with colors).

## Related Documents

- [[DESIGN_PHILOSOPHY]]
- [[DESIGN_REQUIREMENTS]]
- [[ACCESSIBILITY_REQUIREMENTS]]
- [[ANIMATION_GUIDELINES]]

## Open Questions

- Should theme preference be global across the device or configurable per local profile?
- Should ASCEND offer optional accent-color personalization later, or keep one iconic signature palette in v1.0?
- What is the final finalized palette and typography (to be decided in the upcoming Branding & Design System step)?
