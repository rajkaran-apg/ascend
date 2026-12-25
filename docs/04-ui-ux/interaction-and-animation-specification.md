---
title: Interaction and Animation Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - motion
  - milestone-9
---

# Interaction & Animation Specification

## Purpose

Extends [[motion-and-animation-guidelines]] with exact interaction choreography, haptic feedback opportunities, and reduced-motion fallbacks for every core ASCEND interaction.

## Interaction Choreography Matrix

| Interaction | Duration & Curve | Visual Feedback | Haptic (Optional, Device-Supported) | Reduced-Motion Alternative |
| :--- | :--- | :--- | :--- | :--- |
| **Screen navigation (tab / push)** | `220 ms`, `easeOutCubic` | Subtle crossfade + `8 dp` slide | None | Instant swap (`0 ms`) |
| **Button press** | `120 ms`, `easeOutCubic` | `0.97×` press scale + tonal ripple | `selectionClick` (primary only) | Tonal ripple only |
| **Card selection / expand** | `220 ms`, `easeOutCubic` | Border tint + height/fade expand | None | Instant open/close |
| **Progress update (water / macro)** | `450 ms`, `easeOutCubic` | Smooth arc/bar interpolation (capped `100%`!) | `lightImpact` on quick-add | Instant value update |
| **Add / remove entry (+ Undo)** | `220 ms`, `easeOutQuart` | Animated height collapse/insert + toast slide | `lightImpact` on remove | Instant list update + toast |
| **Confirm planned meal → eaten** | `180 ms`, `easeOutCubic` | Dashed border morphs → solid + check fade | `selectionClick` | Instant state swap |
| **Start / finish workout** | `320 ms`, `easeOutQuart` | Full-screen modal rise + summary fade-in | `mediumImpact` on workout complete | Instant fade |
| **Rest timer tick / finish** | `1000 ms` steady numeric (tabular!) | Smooth linear countdown bar; calm highlight at `00:00` | `heavyImpact` / double tap (if enabled) | Same numeric update, no pulse |
| **Calendar month switch** | `220 ms`, `easeOutCubic` | Horizontal slide + fade | None | Instant swap |
| **Achievement unlock** | `320 ms`, `easeOutQuart` | Crisp card rise + soft glow fade (dismissible!) | `mediumImpact` | Static card banner |
| **Profile switch** | `200 ms`, `easeOutCubic` | Quick clean fade-out → swap → fade-in (no stale flash!) | `selectionClick` | Instant swap |
| **Dialogs & Bottom Sheets** | `320 ms` enter / `220 ms` exit | `easeOutQuart` slide up + scrim fade | None | Short opacity fade (`100 ms`) |

## Performance & Motion Hierarchy
- **Primary motion:** Active user feedback (buttons, logging, workout check-off).
- **Secondary motion:** Spatial transitions (sheets, tabs, expanders).
- **Tertiary motion:** Celebrations (brief, quiet, interruptible).
- **Hard ban:** Never animate `BackdropFilter` blur sigma, avoid continuous infinite pulsing/shimmering on active screens, keep heavy parsing/PDF work in background isolates with determinate progress bars.

## Related Documents
- [[motion-and-animation-guidelines]] · [[design-tokens]] · [[accessibility-guidelines]]
