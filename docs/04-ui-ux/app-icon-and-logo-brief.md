---
title: App Icon and Logo Brief
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - branding
  - milestone-7
---

# ASCEND — App Icon & Logo Brief

## Purpose

Professional creative brief for designing ASCEND's original logo suite and Android/iOS app icons. **No final binary icon/logo assets are generated in Milestone 7** (existing Flutter placeholder icons remain untouched until approved design execution).

## Design Goals

- Instantly recognizable at small sizes (`24 × 24 dp`, home screen, notification small icon, Android circular/squircle crop).
- Distinctive silhouette communicating **ascent, progression, discipline, and strength**.
- Premium minimal geometry — **zero tiny text, zero fine noisy lines, zero barbells/biceps clichés**.
- Clean legibility on both light and dark OS backgrounds.
- 100% original mark — perform visual similarity & trademark review before shipping.

## Concept Suite

| Asset Variant | Concept Description | Notes |
| :--- | :--- | :--- |
| **Standalone Symbol** | An original **two-step ascending chevron / kinetic peak** formed by two angled crisp slabs converging upward with an intentional negative-space corridor representing forward climb (`Electric Blue → Violet` gradient on hero variant; solid single color on utility variants) | Must stay crisp as a single-color silhouette |
| **Primary Logo (Horizontal)** | Standalone symbol left + **`ASCEND`** wordmark right (`Plus Jakarta Sans` Bold, wide letter-spacing `+0.10 em`–`+0.12 em`) | Default for splash, website, docs, marketing |
| **Secondary Logo (Stacked)** | Symbol centered above **`ASCEND`** wordmark (+ optional tagline below only at large sizes!) | Square spaces, onboarding hero |
| **App Icon (Master)** | Deep Navy (`#0B132B` → `#070C1A`) background with subtle radial violet/blue depth + crisp centered ascending symbol in bright `Electric Blue → Violet` (`#60A5FA` → `#A78BFA`) or crisp white + electric edge | **Zero text** inside app icon! |
| **Monochrome Version** | Solid `#0F172A` on light / `#FFFFFF` on dark — required for Android themed icons (Material You monochrome layer) & PDF report headers | Single flat vector shape |
| **Light & Dark Variants** | Light background uses `#1D4ED8` / `#0F172A` mark; Dark background uses `#60A5FA` / `#F1F5F9` mark | Minimum `4.5:1` visibility |

## Clear-Space & Minimum-Size Rules

- **Clear space:** Maintain unobstructed padding of at least **`0.5 × symbol height`** around all sides of the standalone symbol or logo lockup.
- **Minimum digital sizes (proposed):**
  - Standalone symbol: **`16 px`** (monochrome notification/status) · **`24 px`** (UI)
  - Primary horizontal logo: **`96 px`** wide (do not render tagline below `220 px` wide!)
- **Android Adaptive Icon safe zone:** Place key foreground symbol strictly inside the centered **`66 × 66 dp`** safe circle within the `108 × 108 dp` adaptive canvas so circle, squircle, and rounded-square masks never clip corners!

## Technical Export Requirements (For Future Asset Milestone)

- **Master source:** Clean scalable vector (`SVG` / Figma source) saved under `design/branding/`.
- **iOS (`AppIcon.appiconset`):** `1024 × 1024 px` opaque PNG (no alpha channel / no pre-rounded corners — iOS masks automatically).
- **Android:** Adaptive icon foreground PNG/vector (`432 × 432 px` master @ xxxhdpi, transparent background) + background layer (`#0B132B` solid or subtle gradient) + **monochrome themed-icon layer** (white single-color vector) + legacy fallback mipmaps.
- **Android notification small icon:** Flat solid white vector on transparent background (no color gradients — Android tints it!).

## Related Documents

- [[brand-identity]]
- [[LOGO_CONCEPT]]
- [[APP_ICON_CONCEPT]]
- [[INTELLECTUAL_PROPERTY_GUIDELINES]]
