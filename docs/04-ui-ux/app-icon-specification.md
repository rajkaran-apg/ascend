---
title: App Icon Specification
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - branding
  - app-icon
  - milestone-10
---

# ASCEND — App Icon Specification

## Master Sources (`design/branding/app-icon/`)
- `ascend-app-icon-master.svg` (`1024×1024` opaque Deep Navy `#0F1C3F → #0B132B → #070C1A` + centered Ascending Monolith).
- `ascend-adaptive-foreground.svg` (`108×108` canvas, mark scaled strictly inside `66×66` safe circle so circle/squircle/rounded-square masks never clip!).
- `ascend-adaptive-background.svg` (`108×108` gradient layer).
- `ascend-adaptive-monochrome.svg` (`108×108` Material You solid white vector layer).
- `ascend-notification-icon.svg` (`24×24` flat white silhouette for Android status bar).

## Platform Export Targets (`design/branding/app-icon/exports/`)
| Platform | File | Size / Format | Notes |
| :--- | :--- | :--- | :--- |
| **iOS App Store** | `ascend-app-icon-1024.png` | `1024×1024` RGB **opaque** PNG (no alpha, no pre-rounded corners!) | Apple applies mask & generates catalog sizes (or copy into `Runner/Assets.xcassets/AppIcon.appiconset/` in asset-wiring step) |
| **Google Play Store** | `ascend-play-store-512.png` | `512×512` PNG | Store listing artwork |
| **Android Adaptive FG** | `android-adaptive-foreground-432.png` | `432×432` RGBA transparent PNG | `xxxhdpi` foreground (`108 dp × 4`) |
| **Android Adaptive BG** | `android-adaptive-background-432.png` | `432×432` PNG | `xxxhdpi` background |
| **Android Monochrome** | `android-adaptive-monochrome-432.png` | `432×432` RGBA transparent PNG | Android 13+ themed icon |
| **Android Notification** | `android-notification-96.png` | `96×96` RGBA transparent PNG | `xxxhdpi` small flat white icon |
| **Complete Android Mipmaps** | `android/mipmap-{mdpi..xxxhdpi}/` | `20` PNGs (`48..192` legacy, `108..432` FG/BG/mono) | Ready to copy into `app/mobile/android/app/src/main/res/` once approved |
| **Complete iOS Icon Catalog** | `ios/AppIcon.appiconset/` | `15` opaque RGB PNGs + `Contents.json` | Exact match to Flutter's `Runner/Assets.xcassets/AppIcon.appiconset/Contents.json` |

> **Wiring Note:** Existing placeholder launcher icons inside `app/mobile/android` & `app/mobile/ios` were **not overwritten** in Milestone 10 per Section 15 exclusions. Wire exports into native mipmaps / `AppIcon.appiconset` after owner approves the final icon mark and trademark clearance!
