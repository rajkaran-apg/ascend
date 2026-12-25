---
title: High-Fidelity UI Overview
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - high-fidelity
  - milestone-9
---

# ASCEND — High-Fidelity UI Design Overview

## Purpose

Translates Milestone 7's brand & design system and Milestone 8's **60-screen UX blueprint (`S-01`–`S-60`)** into implementation-ready high-fidelity visual specifications for both **Dark** and **Light** themes.

> **Honest Tooling Limitation:** No Figma/Sketch/vector GUI plugin is connected in this environment, and no paid image-generation calls were made. All deliverables are precision **token-mapped Markdown visual specs** (`docs/04-ui-ux/` & `design/ui-ux/mockups/01–14/`) plus one offline, Dark/Light-toggleable **HTML/CSS preview board** (`design/ui-ux/mockups/PREVIEW_BOARD.html`) using the exact verified HEX palette and layout geometry. Static screenshots or HTML previews are reviewable prototypes — **not** Figma source files or Flutter code.

## Visual Direction Summary

- **Character:** Premium, futuristic, athletic, minimal, motivational, calm, and approachable across ages **~12–65**.
- **Color anchor:** Deep Navy / Cool Slate foundations with restrained **Electric Blue** (`#60A5FA` dark / `#1D4ED8` light) and **Violet** (`#A78BFA` dark / `#6D28D9` light) accents.
- **Restraint:** No excessive gradients, zero overloaded dashboards, subtle selective liquid-glass only on floating chrome/hero/sheets, minimum `12 sp` captions, zero aggressive bodybuilding imagery, zero streak shaming.

## Shared Global App Shell

| Shell Element | Visual Spec | Scroll / Keyboard / Sheet Behavior |
| :--- | :--- | :--- |
| **Splash (`S-01`)** | Full-bleed `bg.base`, centered Ascending Monolith mark (`72–88 dp`) + wide-tracked `ASCEND` wordmark | Auto-transitions; static under reduced motion |
| **Top App Bar** | `56 dp` + top safe inset; `bg.base` flat at rest → crisp `1 dp border.subtle` bottom divider + `surface.primary` opaque tint on scroll; max 2 trailing `48 dp` icon buttons | Title stays readable; active profile chip (`32 dp` avatar) lives on Home/Insights |
| **Bottom Navigation Bar** | Floating pill (`68 dp` height, `16 dp` side margin, `radius.xl`, optional `blur.glassSubtle` + `surface.glass`, **opaque fallback** on reduced transparency); 5 labeled tabs (`Home`, `Track`, `Calendar`, `Insights`, `More`); active indicator `accent.primaryContainer` pill + filled icon | Hides smoothly on full-screen focus flows (`S-38` Active Workout, `S-15`–`S-21` Smart Import, Onboarding, Unlock) and hides behind keyboard (`viewInsets.bottom > 0`) |
| **Tablet Nav (`≥ 600 dp`)** | Adaptive left `NavigationRail` (`80 dp` compact / `220 dp` expanded) on `surface.primary` + `1 dp border.subtle` right divider | Preserves same 5 destinations |
| **Global Quick Actions** | Accessible directly inside `S-13` Home strip (`+250 ml`, `Meal`, `Workout`, `Sleep`, `Reflect`) — avoids obstructing floating FAB clutter over lists! | Always ≥ `48 dp` tall with clear icon + short label |
| **Notifications & Settings Entry** | Reminders inside `S-13` collapsed card, `S-30`/`S-42`, and `S-55`/`S-57`; Profile selector on `S-13` top-right & `S-55` | Zero badge-spam red dots |
| **Screen Transitions** | Shared-axis subtle fade/slide (`220 ms`, `Curves.easeOutCubic`); modal sheets (`320 ms`, `Curves.easeOutQuart`); reduced-motion instant/opacity crossfade | Preserves Android predictive back & iOS swipe-back |
| **Keyboard & Bottom Sheets** | Sheets lift cleanly with `viewInsets.bottom` + `55%` backdrop scrim + drag handle (`36×4 dp`); focused input scrolls into view | Tap outside / back dismisses safely (prompts if dirty!) |

## Document Map
- [[screen-design-specifications]] · [[dashboard-visual-specification]] · [[component-visual-specifications]]
- [[dark-theme-specification]] · [[light-theme-specification]] · [[chart-visualization-specification]]
- [[interaction-and-animation-specification]] · [[responsive-layout-specification]] · [[flutter-ui-handoff]]
- [[MOCKUP_INDEX]]
