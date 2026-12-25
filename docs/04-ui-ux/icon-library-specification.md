---
title: Icon Library Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - branding
  - icons
  - milestone-10
---

# ASCEND — Icon Library Specification (`48` Original SVGs)

## Grid, Stroke & Style Rules
- **Grid:** `24 × 24` square `viewBox="0 0 24 24"`.
- **Optical padding:** `2–3 px` live-area margin (consistent visual weight across all 24 icons).
- **Outlined variant (`assets/icons/outlined/`):** `fill="none"`, `stroke="currentColor"`, `stroke-width="2"`, `stroke-linecap="round"`, `stroke-linejoin="round"` — inactive states, lists, top bars.
- **Filled variant (`assets/icons/filled/`):** `fill="currentColor"` — active bottom-nav tab, selected toggles, emphasized status pills.
- **Color tinting:** Always tinted dynamically in Flutter via semantic `Theme` tokens (`currentColor` compatible — zero hardcoded colors inside UI icons!).
- **Recommended display sizes:** `14 dp` (badges) · `18 dp` (chips) · `22 dp` (nav/rows) · `24 dp` (app bar/buttons).

## Complete 24-Icon Set (Outlined + Filled = `48` Files)
`home`, `nutrition`, `meals`, `food`, `hydration`, `water`, `workouts`, `exercise`, `sleep`, `recovery`, `reflection`, `calendar`, `achievements`, `league`, `reports`, `analytics`, `profiles`, `settings`, `notifications`, `import`, `export`, `backup`, `privacy`, `security`.
