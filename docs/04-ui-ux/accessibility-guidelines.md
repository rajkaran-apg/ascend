---
title: ASCEND Accessibility Guidelines
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - ui-ux
  - accessibility
  - milestone-7
---

# ASCEND — Accessibility Guidelines

## Purpose

Operationalizes [[ACCESSIBILITY_REQUIREMENTS]] into concrete design-system rules verified against our palette, typography, components, and motion tokens so ASCEND serves users aged approximately **12–65**.

## Core Standards (WCAG 2.1 / 2.2 AA Aligned)

| Area | Design-System Rule | Verification |
| :--- | :--- | :--- |
| **Text Contrast** | Normal text ≥ **`4.5:1`**; large text (`≥ 18 pt` / `14 pt bold`) & interactive UI boundaries ≥ **`3.0:1`** | All semantic pairs in [[color-system]] verified mathematically (`4.76:1`–`17.85:1` for text; `3.00:1`–`4.26:1` for `border.strong`) |
| **Dynamic Text Scaling** | Support OS `TextScaler` / Dynamic Type up to **`2.0×`** without clipping, overlapping, or hidden controls | Flexible card heights, wrap/stack breakpoints, widget tests at `2.0×` scale |
| **Touch Targets** | Minimum interactive hit area **`48 × 48 dp`** (satisfies both Android `48 dp` and iOS `44 pt`) | Adequate spacing around destructive buttons (e.g., *Delete profile*) |
| **Non-Color Indicators** | **Never** rely on color alone for status, progress, errors, or comparisons | `PLANNED` (dashed border + label), `ACTUAL` (solid + checkmark), `REST DAY` (calm moon/leaf icon + text), `UNKNOWN` (`—` + info badge), charts (patterns/labels + legend) |
| **Color-Vision Safety** | Avoid pure red/green opposition without shape/icon support | Blue/violet brand axis + distinct icons + clear text labels |
| **Screen Readers (`TalkBack` / `VoiceOver`)** | Meaningful semantic labels, logical reading order, state traits (`selected`, `checked`, `button`, `header`), live announcements for errors/toasts | Every icon-only button carries a label; charts expose a plain-text summary + optional data-table view |
| **Reduced Motion** | Honor `MediaQuery.disableAnimationsOf(context)` / OS reduce-motion | Replace slides/springs/progress fills with instant (`0 ms`) or gentle opacity swaps |
| **Reduced Transparency / High Contrast** | Honor OS high-contrast & reduce-transparency preferences | Swap `surface.glass` → opaque `surface.elevated` with crisp `border.strong` |
| **Plain Language & Cognitive Load** | Clear sentences, minimal jargon, consistent verb-first buttons, step-by-step error recovery | Smart Import warnings, legal disclaimers, and backup passphrase risks written simply for both teens and older adults |
| **Low-Vision Usability** | Generous line height (`1.5` on body), tabular numbers, high-contrast focus ring (`2 dp`), printable light PDFs | Test Dark & Light themes in bright outdoor sunlight and dim gym lighting |

## Quick Accessibility Check (Required on Every Screen Spec)
1. Usable cleanly at `1.0×`, `1.5×`, and `2.0×` text scale?
2. Every control ≥ `48 × 48 dp` with clear label?
3. Understandable in grayscale (zero color-only meaning)?
4. Works with `TalkBack` / `VoiceOver` without announcing unlabeled icons or raw numbers?
5. Calm opaque fallback when glass blur is disabled?

## Related Documents

- [[ACCESSIBILITY_REQUIREMENTS]]
- [[color-system]]
- [[typography-system]]
- [[design-tokens]]
- [[motion-and-animation-guidelines]]
