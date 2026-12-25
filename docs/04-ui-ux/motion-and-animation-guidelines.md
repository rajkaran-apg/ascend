---
title: Motion and Animation Guidelines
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

# ASCEND — Motion and Animation Guidelines

## Purpose

Expands [[ANIMATION_GUIDELINES]] with exact token timings, easing curves, performance rules, and accessibility fallbacks so motion feels calm, crisp, and intentional — never flashy or sluggish.

## Motion Character

- **Physical & grounded:** Fast start, soft confident settle (`Curves.easeOutCubic` / `easeOutQuart`) — no exaggerated cartoon bounce.
- **Interruptible:** Every tap cancels/retargets in-flight transitions immediately (critical for rapid gym set logging and water quick-adds).
- **Restraint:** Reserve hero motion for moments that matter (achievement unlock, workout completed, progress ring fill) — keep forms, tables, and dense lists crisp and quiet.

## Token Mapping

| Interaction | Duration Token | Curve Token | Motion Description |
| :--- | :--- | :--- | :--- |
| **Button press / chip select / set checkbox** | `motion.fast` (`120 ms`) | `curve.standard` | Subtle scale (`0.97` → `1.0`) or tonal fill fade |
| **Tab switch / inline expand / Planned ↔ Actual toggle** | `motion.standard` (`220 ms`) | `curve.standard` | Gentle crossfade + slight vertical slide (`8–12 dp`) |
| **Bottom sheet / dialog / Smart Import warning expand** | `motion.emphasized` (`320 ms`) | `curve.enter` / `curve.exit` | Smooth slide + scrim fade |
| **Daily progress ring / chart period switch** | `motion.calm` (`450 ms`) | `curve.standard` | Smooth sweep to new value (capped at 100% visually!) |
| **Achievement unlock / character cameo** | `motion.emphasized` (`320 ms`) | `curve.enter` | Warm subtle rise + fade; dismissible immediately |
| **Reduced-motion mode** | `motion.instant` (`0 ms`) or `≤ 120 ms` fade | Linear | No slides, bounces, zoom transitions, or animated blur |

## Performance Rules (Mid-Range & Older Devices)

- Animate **opacity**, **transform**, and **clip** on compositor layers only — **never** animate `BackdropFilter` blur sigma or large shadow radii frame-by-frame.
- Zero continuous infinite shimmer/pulse animations on primary tracking screens (saves battery and reduces visual fatigue).
- Keep any future `rive` character animations optional, lightweight, triggered only on state changes, and replaced by crisp static artwork in reduced-motion or minimal mode.

## Related Documents

- [[ANIMATION_GUIDELINES]]
- [[design-tokens]]
- [[accessibility-guidelines]]
- [[mascot-and-character-direction]]
