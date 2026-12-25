---
title: Animation Guidelines
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - ui-ux
---

# Animation Guidelines

## Purpose

Sets purposeful motion guidelines so ASCEND feels fluid, responsive, and premium without slowing down daily logging, draining battery, or compromising comfort.

## Motion Principles (Proposed)

1. **Purpose over decoration:** Motion should clarify hierarchy, confirm state changes (meal logged, water added, set completed, milestone unlocked), and maintain spatial continuity — not entertain for its own sake.
2. **Fast & interruptible:** High-frequency logging controls (water quick-add, set check-off, tab switch) use crisp transitions that never block rapid consecutive taps.
3. **Calm restraint:** Avoid bouncy/jittery loops, distracting infinite shimmer on logging screens, or flashing effects that can strain eyes or trigger discomfort.
4. **Reduced-motion compliance:** Respect OS reduce-motion settings by replacing large slides/scales/celebrations with subtle crossfades or instant state updates.
5. **Performance budget:** Prefer compositor-friendly transforms and opacity transitions; avoid animating expensive full-screen blur radii continuously on mid-range/older devices.

## Suggested Motion Categories (To Be Prototyped)

| Category | Example | Character |
| :--- | :--- | :--- |
| **Micro-feedback** | Set completion check, water increment ring, toggle | Quick, tactile, restrained |
| **Navigation & Sheets** | Opening meal editor, Smart Import review sheet, filters | Smooth, spatially grounded |
| **Data Transitions** | Chart period switch (daily → weekly → monthly) | Crisp interpolation with readable labels |
| **Celebrations** | Achievement unlock, milestone with motivational character | Warm, brief, dismissible, respectful of reduce-motion |
| **Rest / Recovery UI** | Rest-day badge & sleep check-in | Gentle, calm, unhurried |

## Related Documents

- [[DESIGN_PHILOSOPHY]]
- [[THEME_SYSTEM]]
- [[ACCESSIBILITY_REQUIREMENTS]]
- [[MOTIVATIONAL_CHARACTERS]]

## Open Questions

- Which animation approach fits best for original motivational characters (e.g., lightweight vector/Lottie/Rive vs. crisp static illustrated states in v1.0)?
- What maximum asset footprint is acceptable for character animations?
