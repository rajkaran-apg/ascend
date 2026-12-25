---
title: ASCEND Design Principles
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

# ASCEND — Design Principles

## Purpose

Extends the foundational Step 2 [[DESIGN_PHILOSOPHY]] into concrete system-level design principles and **liquid-glass implementation rules** that govern every future screen and reusable component.

## Core Design Principles

1. **Clarity Under Motion:** A user holding a dumbbell or standing in a bright kitchen should understand today's status in under two seconds. Hierarchy and whitespace always beat visual density.
2. **Sustainable Encouragement:** Visual language rewards balanced consistency and treats planned rest days with the same dignity as training days — never loud red "failure" walls.
3. **Honest Visual States:** *Planned* vs. *actual*, *verified* vs. *uncertain (Smart Import)*, *known value* vs. *unknown (`NULL`)*, and *local* vs. *global* are always unmistakable via shape, icon, and label — never color alone.
4. **Two-Theme Equality:** Dark mode (deep navy foundation) and Light mode (crisp cool-slate foundation) are designed side by side with verified WCAG AA contrast — never mechanically inverted.
5. **Accessible by Default (Ages ~12–65):** Big comfortable tap targets, OS dynamic text scaling, plain wording, non-color indicators, and forgiving error recovery are baseline requirements, not afterthoughts.
6. **Low-Friction One-Handed Flow:** Primary daily actions live in natural thumb-reach zones; deep analytics and settings stay neatly structured one level deeper.

## Liquid-Glass Visual Language & Restraint Rules

ASCEND adopts a **restrained liquid-glass direction** — inspired by layered optical depth, **never** blurry unreadable UI soup.

| Principle | Specification |
| :--- | :--- |
| **Where glass IS allowed** | Floating bottom navigation bar, top-level hero/summary card on Home, modal bottom sheets, transient toast/snackbar surfaces, optional subtle widget sheen |
| **Where glass is NOT allowed** | Dense workout logging tables, food lists, Smart Import review rows, long reflection editors, forms/inputs, PDF export pages, error dialogs |
| **Blur ceiling** | Subtle backdrop blur only (`sigma` ≈ `10–16` logical px proposed); avoid stacking multiple blurred layers directly over each other |
| **Surface tinting** | High-opacity translucent fill (**Dark:** `rgba(19, 29, 58, 0.78–0.88)` · **Light:** `rgba(255, 255, 255, 0.80–0.90)`) with crisp `1 px` highlight border |
| **Contrast override** | Never place body or muted text over busy artwork/gradients behind glass — text contrast **always** stays ≥ `4.5:1` |
| **Performance & fallback** | Provide clean **opaque elevated surfaces** (`surfaceElevated`) when **Reduced Transparency**, **High Contrast**, **Power Saver**, or low-end GPU performance issues apply |
| **Reduced motion** | Static glass tint/border only — no shimmering animated highlights when reduce-motion is enabled |

## Anti-Patterns to Reject

- Generic pure-black (`#000000`) + neon-green/acid-yellow gym dashboards.
- Making every single card and list item translucent glass.
- Hiding critical nutrition/import uncertainty inside tiny tooltips.
- Overly aggressive crimson streaks or flashing celebration overlays.

## Related Documents

- [[brand-identity]]
- [[color-system]]
- [[design-tokens]]
- [[component-library-specification]]
- [[accessibility-guidelines]]
- [[motion-and-animation-guidelines]]
