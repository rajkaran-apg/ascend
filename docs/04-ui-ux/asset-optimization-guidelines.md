---
title: Asset Optimization Guidelines
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - branding
  - performance
  - milestone-10
---

# ASCEND — Asset Optimization Guidelines

## Size Targets (Recommended for Offline Mobile Bundle)
- **UI icons (`SVG`):** `< 1 KB` each (`48` icons total ≈ `< 25 KB`).
- **Editorial illustrations (`SVG`):** `< 2 KB` each (`14` total ≈ `< 25 KB`).
- **Logos (`SVG`):** `< 2 KB` each.
- **App icon exports (`PNG`):** Keep `1024×1024` RGB opaque cleanly compressed (`< 250 KB`); adaptive layers `< 80 KB`.
- **Future character portraits (`WebP`):** Target **`≤ 100 KB`** per pose (`720×720` max) instead of multi-MB PNGs.
- **Bundled OFL fonts:** Subset or bundle only needed weights (`Plus Jakarta Sans` 600/700 + `Inter` 400/500/600).

## Future Flutter Loading & Caching Recommendations *(Do Not Implement Yet)*
1. Precache only critical launch/home raster assets (not all character expressions at startup!).
2. Pass explicit `cacheWidth` / `cacheHeight` on `Image.asset` so decoded bitmaps stay sized to physical pixels.
3. For SVG rendering later, evaluate adding `flutter_svg` (MIT) only when SVG assets actually wire into widgets (check maintenance & compile performance).
4. Keep master sources inside `design/branding/` and ship only required runtime assets inside `assets/` referenced in `pubspec.yaml`.
