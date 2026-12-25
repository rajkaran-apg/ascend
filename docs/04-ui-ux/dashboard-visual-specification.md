---
title: Dashboard Visual Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - home
  - milestone-9
---

# Home Dashboard Visual Specification (`S-13` & `S-14`)

## Purpose

Exact high-fidelity visual blueprint for the **Home Dashboard** across Dark and Light themes, every card state, and responsive sizing — extending [[home-dashboard-wireframe]].

## Vertical Rhythm & Layout (Phone, `390 × 844 dp` Reference)

| Block | Surface / Style | Spacing / Sizing | Key Visual Hierarchy |
| :--- | :--- | :--- | :--- |
| **1. Top Header** | Transparent over `bg.base` (becomes opaque on scroll) | `16 dp` side padding, `12 dp` bottom gap | Left: `type.bodyMedium` greeting (`Good morning`) + `type.screenTitle` alias (`<Alias>`) · Right: `32 dp` avatar chip (`S-10`) + `48 dp` Customize icon (`S-14`) |
| **2. Active Workout Banner** *(conditional)* | Solid `accent.primaryContainer`, `1 dp accent.primary` left stripe, `radius.md` | `12 dp` pad, `12 dp` below | Pulse-free dot + `Upper A · 00:18:42` + `Resume` pill |
| **3. Hero Daily Focus Card** *(selective glass!)* | `surface.glass` (`82%` dark / `86%` light) + `blur 12` + `1 dp` glass rim (`radius.xl`, `20 dp` pad); opaque `surface.elevated` fallback | Full width inside `16 dp` margins | Left: **`88 dp` Progress Ring** (`10 dp` stroke, `68%` `type.statCompact`, visually capped at `100%`) · Right: `Balanced day` heading, `1 rest banked` calm pill (`status.restDay`), optional 1-line character note in `text.secondary` |
| **4. Smart Import Banner** *(early/empty users, dismissible)* | `surface.elevated`, `1.5 dp` subtle dashed `accent.secondary` border, `radius.lg` | `16 dp` pad | Small `ON-DEVICE` pill + `"Have a plan file? Import it privately."` + compact `Import plan` button + `Dismiss` icon (`48 dp`) |
| **5. Quick Actions Strip** | Horizontal scrollable row of `radius.md` pill buttons (`surface.primary`, `1 dp border.subtle`) | `48 dp` min height, `8 dp` gaps | `+250 ml` · `Log meal` · `Workout` · `Sleep` · `Reflect` |
| **6. Core Today Cards** | `surface.primary`, `1 dp border.subtle`, `radius.lg`, `16 dp` pad, `12 dp` vertical gap | Stacked on phone; 2-col grid on tablet (`≥ 600 dp`) | **Workout** (solid primary action or calm `REST DAY` card) · **Nutrition** (dual bar: solid `ACTUAL` vs dashed `PLANNED` marker, `—` if unknown) · **Hydration** (mini `48 dp` ring + `+250` inline chip; neutral message if target reached) |
| **7. Collapsible "More for today"** | `surface.primary` accordion header (`48 dp` tap row), **collapsed by default** | Opens softly (`220 ms`) | Compact rows for **Sleep & Recovery**, **Upcoming Reminder**, **Daily Reflection** (`Saved` / `Not written`) |
| **8. Bottom Clearance** | Empty space clearing floating `68 dp` nav bar + bottom safe inset + `16 dp` | `≥ 104 dp` bottom scroll padding | Never traps last card behind floating nav! |

## Visual State Variations
- **New-User Empty:** Hero ring displays `0%` calmly in neutral track color with *"Start with one small win"*; Smart Import banner sits directly below hero.
- **Completed / Balanced:** Ring turns `status.success` (`#34D399` dark / `#047857` light) with calm check badge; zero flashing confetti; optional brief character line.
- **Planned Rest Day:** Workout card uses `status.restDay` moon/leaf icon + calm slate pill (`REST DAY · Streak preserved`); ring stays intact.
- **Offline:** Zero warning banner or greyed-out controls — 100% full visual fidelity!

## Related Documents
- [[high-fidelity-ui-overview]] · [[dark-theme-specification]] · [[light-theme-specification]] · [[03-home/MOCKUP_SPEC|Home Mockup Spec]]
