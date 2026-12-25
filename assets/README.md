# ASCEND — Production Visual Assets (`assets/`)

> Offline-first asset directory prepared for future Flutter `pubspec.yaml` wiring (do **not** declare unused folders in `pubspec.yaml` until assets are wired in an approved milestone).

## Directory Structure

| Folder | Contents | Status |
| :--- | :--- | :--- |
| `icons/outlined/` | 24 original UI icons (`24×24` SVG, `2 px` stroke, `currentColor`) | Ready |
| `icons/filled/` | 24 original UI icons (`24×24` SVG, filled active state) | Ready |
| `illustrations/` | 14 original editorial geometric SVGs (`240×180`) | Ready |
| `characters/` | 4 stylized original companion avatar emblem SVGs (`KAI`, `MIRA`, `SORA`, `TAKU`) | Emblem placeholders ready; full anime portraits pending |
| `images/` | Raster logo exports (`7` PNGs + `ascend-symbol-512.png`) + `badges/` (`6` SVGs), `avatars/` (`4` SVGs), `backgrounds/` (`2` SVGs) | Ready |
| `fonts/` | Reserved for offline-bundled SIL OFL 1.1 fonts (`Plus Jakarta Sans`, `Inter`, optional `Noto Sans Devanagari`) | Pending download & license copy |
| `animations/` | Reserved for optional lightweight motion assets (e.g., `rive`) | Empty |
| `localization/` | Reserved for future ARB/translation files | Empty |
| `sounds/` | Reserved for optional subtle rest-timer chime | Empty |

## Master Source Files
Master editable logo and app-icon vectors + platform PNG exports live separately under `design/branding/{logo,app-icon,identity}/`.

## Manifest & Licensing
See **`ASSET_MANIFEST.md`** for exact dimensions, formats, theme compatibility, usage, creation method, and licensing status of every asset. All Milestone 10 SVG/PNG artwork is **100% original work created for ASCEND** (zero third-party copyrighted IP).
