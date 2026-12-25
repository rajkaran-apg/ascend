---
title: Mockup Spec — Profiles (S-10 to S-12, S-59)
project: ASCEND
status: Proposed
created: 2026-12-25
tags: [ascend, mockups, milestone-9]
---

# 02 — Profiles High-Fidelity Mockup Spec (`S-10`–`S-12`, `S-59`)

- **Dark vs. Light:** Cards `#0B132B` / `#FFFFFF` with `border.subtle`; active profile gets `2 dp` `#60A5FA` / `#1D4ED8` avatar ring + tonal `Active` pill.
- **Screens:**
  - **`S-10` Profile Switcher (`T-3`):** `44 dp` avatars, alias in `cardTitle`, tiny lock icon (`14 dp`) if protected, zero preview of health/reflection data on inactive profiles, `+ Add profile` outlined button.
  - **`S-11` Edit Profile & Lock (`T-4`):** Grouped settings rows, `Include in Local League` toggle with explicit privacy subtitle, honest amber no-cloud-recovery callout when PIN enabled, destructive `Delete profile` separated at bottom in `status.error`.
  - **`S-12` Unlock Gate (`T-1`):** Neutral alias/avatar on `bg.base`, masked dot indicators, **`56×56 dp` circular keypad buttons** on `surface.elevated`, biometric icon button, cooldown timer text (`Wait 30s`).
  - **`S-59` Delete Profile Dialog (`T-8`):** `maxW 360 dp`, crimson warning icon, bulleted permanent-loss scope, `Export backup first` secondary link, confirm checkbox unlocking `Delete <Alias> permanently`.
- **Ref:** [[01-onboarding-and-profiles]] · [[profile-management-flows]]
