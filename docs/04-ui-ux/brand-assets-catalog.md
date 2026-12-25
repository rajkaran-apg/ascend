---
title: Brand Assets Catalog
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - branding
  - assets
  - milestone-10
---

# ASCEND — Brand Assets Catalog

## Purpose

Master overview of all visual assets produced in **Milestone 10** — distinguishing genuine editable SVG vectors and rendered PNG exports from items still requiring future commissioning (anime-style character portraits, bundled OFL font binaries, final launcher mipmap wiring).

## Asset Inventory Summary

| Category | Location | Format | Count | Status |
| :--- | :--- | :--- | :- | :--- |
| **Master Logos & Symbols** | `design/branding/logo/` | SVG | `9` | Created (original vector) |
| **App Icon Masters & Layers** | `design/branding/app-icon/` | SVG | `5` | Created (original vector) |
| **App Icon & Logo Raster Exports** | `design/branding/app-icon/exports/` & `assets/images/` | PNG | `48` | Verified (`15` iOS `AppIcon.appiconset` opaque PNGs + `20` Android `mipmap-mdpi..xxxhdpi` + `6` root icon/notification PNGs + `7` logo/symbol PNGs) |
| **UI Icon Library (Outlined + Filled)** | `assets/icons/{outlined,filled}/` | SVG (`24×24`) | `48` (`24` pairs) | Created (original vector) |
| **Empty-State & Feature Illustrations** | `assets/illustrations/` | SVG (`240×180`) | `14` | Created (original vector) |
| **Supporting SVGs (Badges, Avatars, Hero BGs)** | `assets/images/{badges,avatars,backgrounds}/` | SVG | `12` | Created (`6` achievement badges, `4` geometric avatars, `2` subtle ambient backgrounds) |
| **Companion Avatar Emblems** | `assets/characters/` | SVG (`256×256` viewBox `128`) | `4` | Created (minimal geometric emblems — **not** full anime portraits!) |
| **Visual Showcase Board** | `design/branding/BRAND_ASSET_PREVIEW.html` | HTML/SVG | `1` | Offline Dark/Light preview board (incl. `128/72/48/24 px`, mono, & circle mask checks) |
| **Full Anime-Style Character Portraits** | `assets/characters/` | High-res PNG/WebP | `0` | **Pending** (requires approved `banana` generation plan or illustrator) |
| **Bundled OFL Font Files** | `assets/fonts/` | TTF/OTF | `0` | **Pending** (download `Plus Jakarta Sans`, `Inter`, optional `Noto Sans Devanagari` + `OFL.txt` when approved) |
| **Platform Launcher Icon Wiring** | `app/mobile/android` & `ios` | Native sets | `0` | **Deferred** (exports ready in `design/branding/app-icon/exports/`; native placeholders untouched) |

## Complete Machine-Readable Manifest
- **`assets/ASSET_MANIFEST.md`** — path, type, dimensions, format, theme compatibility, intended usage, creation method, license, optimization status.

## Related Documents
- [[logo-usage-guidelines]] · [[app-icon-specification]] · [[character-artwork-guidelines]] · [[illustration-guidelines]] · [[icon-library-specification]] · [[asset-optimization-guidelines]]
