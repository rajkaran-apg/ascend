---
title: Light Theme Visual Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - light-theme
  - milestone-9
---

# Light Theme Specification

## Purpose

Complete visual specification for ASCEND's **Light Theme** — crafted independently (NOT a mechanical inversion of Dark Theme!) on a crisp cool-slate foundation with rich accessible blue/violet accents for bright daylight, classrooms, offices, and older readers. All contrast ratios verified in [[color-system]].

## Surface & Component Bindings

| Surface / Element | Exact Token / Value | Notes |
| :--- | :--- | :--- |
| **Scaffold Background** | `bg.base` **`#F6F8FC`** | Soft cool-slate tint so `#FFFFFF` cards pop subtly with calm separation |
| **Primary Card Surface** | `surface.primary` **`#FFFFFF`** | `1 dp border.subtle` (`#D5DEEA`), `radius.lg` (`18 dp`), ultra-soft shadow `#0F172A @ 5%` |
| **Elevated / Nested Surface** | `surface.elevated` **`#EEF2F7`** | Selected rows, nested summary strips, chips, **opaque fallback for glass** |
| **Highest Interactive Surface** | `surface.highest` **`#E2E8F0`** | Progress tracks, pressed overlays, inactive toggles |
| **Floating Glass Chrome** | `rgba(255, 255, 255, 0.86)` + `blur sigma 12` + `1 dp #D5DEEA` rim + soft shadow `#0F172A @ 10%` | Crisp daylight glass feel — **only** on floating nav, Home hero card, modal sheets, transient toasts |
| **App Bar (Scrolled)** | `#FFFFFF` @ `96%` + `1 dp #D5DEEA` bottom border | Clean hairline separation |
| **Bottom Navigation** | Floating glass pill (or opaque `#FFFFFF` fallback); active icon/label `#1D4ED8` on `#DBEAFE` pill; inactive `#475569` | Strong daylight legibility |
| **Primary Text / Heading** | `#0F172A` (`17.85:1` on `#FFFFFF`) | Deep slate ink — sharper and warmer than flat `#000000` |
| **Secondary Text** | `#475569` (`7.58:1`) | Subtitles, labels |
| **Muted / Caption Text** | `#64748B` (`4.76:1` on `#FFFFFF`) · `#5B6B82` (`4.83:1` on `#EEF2F7`) | Note darker tint on elevated cards to guarantee AA ≥ `4.5:1`! |
| **Icons** | Primary `#0F172A`, Secondary `#475569`, Active `#1D4ED8`, Secondary accent `#6D28D9` | Rounded `2 px` stroke |
| **Borders & Dividers** | Decorative `#D5DEEA` · Interactive input `#6B7C93` (`4.26:1`) · Focused `#1D4ED8` (`2 dp`) | Crisp AA UI boundaries |
| **Progress Rings & Bars** | Track `#E2E8F0`; Primary `#1D4ED8`; Balanced `#047857`; Hydration `#0369A1`; Rest `#475569` | Clear solid contrast in sunlight |
| **Charts** | Gridlines `#D5DEEA` (dashed); Axes/labels `#475569`; Series: `#1D4ED8` (solid), `#6D28D9` (dashed/diamond), `#0369A1`, `#047857` | Darker calibrated hues prevent washed-out lines on white! |
| **Primary Button** | Fill `#1D4ED8` (or hero `#2563EB` @ `5.17:1`), Text `#FFFFFF` (`6.70:1`), `radius.md`, `52 dp` | Rich confident tap target |
| **Secondary / Outlined Button** | `#FFFFFF` fill, `1.5 dp #6B7C93` border, `#0F172A` text | Clear daylight contrast |
| **Inputs** | Fill `#FFFFFF`, border `#6B7C93` (`1.5 dp`), focused `#1D4ED8` (`2 dp`), error `#B91C1C` + icon | Persistent visible label `#475569` |
| **Dialogs & Bottom Sheets** | Surface `#FFFFFF`, scrim `#0F172A @ 42%`, soft shadow `#0F172A @ 12%` | Airy yet distinct |
| **Status Badges** | Soft light tint (`#ECFDF5`, `#FFFBEB`, `#FEF2F2`, `#F0F9FF`, `#F1F5F9`) + dark semantic text (`#047857`, `#B45309`, `#B91C1C`, `#0369A1`, `#475569`) | Printable, calm, zero pastel wash-out |

## Light-Theme Differences vs. Dark (Why Not Mechanically Inverted)
- **Darker calibrated accents:** Blue shifts `#60A5FA → #1D4ED8`; violet `#A78BFA → #6D28D9`; emerald `#34D399 → #047857`; amber `#FBBF24 → #B45309` to pass AA text contrast on `#FFFFFF`.
- **Subtle elevation shadows** replace dark-mode outer glow rims.
- **`text.muted` shifts slightly darker on `#EEF2F7`** (`#5B6B82`) to remain ≥ `4.5:1`.
- Matches printable PDF export styling seamlessly.
- `SystemUiOverlayStyle` uses dark status/nav bar icons against `#F6F8FC`.

## Related Documents
- [[dark-theme-specification]] · [[color-system]] · [[high-fidelity-ui-overview]] · [[flutter-ui-handoff]]
