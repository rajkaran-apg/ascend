---
title: Dark Theme Visual Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - dark-theme
  - milestone-9
---

# Dark Theme Specification

## Purpose

Complete visual specification for ASCEND's **Dark Theme** (designed intentionally on a Deep Navy foundation — ideal for low-light gyms, evening reflections, and OLED comfort). All contrast ratios verified in [[color-system]].

## Surface & Component Bindings

| Surface / Element | Exact Token / Value | Notes |
| :--- | :--- | :--- |
| **Scaffold Background** | `bg.base` **`#070C1A`** | Deep midnight navy — avoids harsh `#000000` smearing while staying calm & OLED-friendly |
| **Primary Card Surface** | `surface.primary` **`#0B132B`** | `1 dp` `border.subtle` (`#253252`), `radius.lg` (`18 dp`), zero heavy drop shadow |
| **Elevated / Nested Surface** | `surface.elevated` **`#131D3A`** | Selected rows, nested summary strips, chips, **opaque fallback for glass** |
| **Highest Interactive Surface** | `surface.highest` **`#1B2748`** | Progress tracks, pressed overlays, inactive toggle tracks |
| **Floating Glass Chrome** | `rgba(19, 29, 58, 0.82)` + `blur sigma 12` + `1 dp rgba(255,255,255,0.10)` rim | Top highlight sheen (`gradient.darkGlassSheen`) — **only** on floating nav, Home hero card, modal sheets, transient toasts |
| **App Bar (Scrolled)** | `#0B132B` @ `96%` + `1 dp #253252` bottom border | Keeps title sharp over scrolled cards |
| **Bottom Navigation** | Floating glass pill (or opaque `#131D3A` fallback); active icon/label `#60A5FA` on `#172554` pill; inactive `#B3C0D4` | Zero low-contrast grey icons |
| **Primary Text / Heading** | `#F1F5F9` (`16.78:1` on `#0B132B`) | Crisp cool-white, zero eye-burning pure `#FFFFFF` glare |
| **Secondary Text** | `#B3C0D4` (`9.99:1`) | Subtitles, metadata, labels |
| **Muted / Caption Text** | `#8FA1BC` (`7.00:1` on `#0B132B`; `6.32:1` on `#131D3A`) | Timestamps, helper hints |
| **Icons** | Primary `#F1F5F9`, Secondary `#B3C0D4`, Active `#60A5FA`, Secondary accent `#A78BFA` | Consistent `2 px` rounded stroke |
| **Borders & Dividers** | Decorative `#253252` · Interactive input `#4F6286` (`3.00:1`) · Focused `#60A5FA` (`2 dp`) | Distinct input affordance |
| **Progress Rings & Bars** | Track `#1B2748`; Primary `#60A5FA`; Balanced `#34D399`; Hydration `#38BDF8`; Rest `#94A3B8` | Subtle capped glow only at 100%, zero neon bleed |
| **Charts** | Gridlines `#253252` (dashed); Axes/labels `#8FA1BC`; Series: `#60A5FA` (solid), `#A78BFA` (dashed/diamond), `#38BDF8`, `#34D399` | Always paired with shapes & labels |
| **Primary Button** | Fill `#60A5FA`, Text `#070C1A` (`7.67:1`), `radius.md`, `52 dp` | High clarity even in bright outdoor glance |
| **Secondary / Outlined Button** | Transparent or `#131D3A` fill, `1.5 dp #4F6286` border, `#F1F5F9` text | Clean hierarchy |
| **Inputs** | Fill `#0E1730` / `#131D3A`, border `#4F6286` (`1.5 dp`), focused `#60A5FA` (`2 dp`), error `#FCA5A5` + icon | Persistent visible label `#B3C0D4` |
| **Dialogs & Bottom Sheets** | Surface `#131D3A` (sheet optional glass), scrim `#000000 @ 55%`, border `#253252` | Elevation shadow `#000000 @ 45%` |
| **Status Badges** | Tonal dark bg (`hue @ 16%`) + crisp foreground (`#34D399`, `#FBBF24`, `#FCA5A5`, `#38BDF8`, `#94A3B8`) + icon + text | Never solid neon blocks |

## Dark-Theme Restraint Notes
- Use the `#2563EB → #7C3AED` gradient **only** on the hero icon/mark and tiny celebratory ring highlights — never as a full-screen background.
- Keep `SystemUiOverlayStyle` set to light status/nav bar icons against `#070C1A`.

## Related Documents
- [[light-theme-specification]] · [[color-system]] · [[high-fidelity-ui-overview]] · [[flutter-ui-handoff]]
