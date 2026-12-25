---
title: Mockup Spec — Home Dashboard (S-13, S-14)
project: ASCEND
status: Proposed
created: 2026-12-25
tags: [ascend, mockups, milestone-9]
---

# 03 — Home Dashboard High-Fidelity Mockup Spec (`S-13`, `S-14`)

- **Authoritative visual layout:** [[dashboard-visual-specification]] + live preview in **`PREVIEW_BOARD.html`**.
- **Selective Glass:** Used **only** on Hero Focus Card + floating bottom navigation pill (opaque `surface.elevated` fallback when reduced transparency/high contrast active).
- **Screens:**
  - **`S-13` Home Dashboard (`T-2`):** Header + optional Active Workout bar + Glass Hero Focus Card (`88 dp` capped ring + calm status + optional 1-line note) + dashed violet Smart Import early-user banner (`ON-DEVICE` pill) + horizontal Quick Actions + stacked Workout/Rest, Nutrition (*Planned dashed vs Actual solid*), Hydration cards + collapsed *More for today* accordion.
  - **`S-14` Customize Sheet (`T-8`):** `radius.xl` top sheet, toggle switches + accessible Up/Down arrows + drag handles + `Reset defaults`.
- **Dark vs. Light:** Full visual parity; Light adds subtle `5%` card shadow while Dark uses crisp `#253252` hairline border.
- **Ref:** [[home-dashboard-wireframe]] · [[02-home-and-smart-import]]
