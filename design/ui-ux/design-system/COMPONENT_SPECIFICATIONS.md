---
title: Component Specifications Index
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - components
  - milestone-7
---

# ASCEND — Component Specifications (`design/ui-ux/design-system/`)

> Full specification matrix (purpose, visual appearance, states, sizing, behavior, accessibility): [[component-library-specification]].

## Component Groups Covered (28 Components)
1. **Actions & Navigation:** Primary button, Secondary button, Text button, Icon button, Top navigation bar, Bottom navigation bar, Tabs
2. **Surfaces & Data Display:** Standard card, Metric/stat card, Linear progress indicator, Progress ring, Charts & graphs (`fl_chart`), Calendar cell, Badge/pill, Chip
3. **Inputs & Forms:** Input field, Search field, Dropdown / Picker
4. **Overlays & Feedback:** Dialog, Bottom sheet, Snackbar/Toast, Confirmation state
5. **Domain-Specific Reusable Cards:** Profile selector card, Achievement card, Workout card, Meal card, Hydration control, Empty / Loading / Error states

## Implementation Note for Future Flutter Milestone
Build reusable components under `app/mobile/lib/shared/components/` consuming `Theme.of(context)` + `ThemeExtension` tokens **only** — no raw hex literals inside widgets, and accompany every interactive component with widget tests covering Dark, Light, `2.0×` text scaling, and semantics.
