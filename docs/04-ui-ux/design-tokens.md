---
title: ASCEND Design Tokens
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - design-system
  - ui-ux
  - milestone-7
---

# ASCEND — Design Tokens Specification

## Purpose

Single canonical specification of ASCEND's Flutter-ready design tokens (colors, typography, spacing, layout, radii, borders, elevation, opacity, motion, icons, component sizes, and safe areas). Designed to map cleanly into `ThemeData`, `ColorScheme`, and small `ThemeExtension` classes with zero extra packages.

## 1. Color & Typography Tokens
- **Colors:** See [[color-system]] (`bg.*`, `surface.*`, `border.*`, `text.*`, `accent.*`, `status.*`, `state.*`, `gradient.*`).
- **Typography:** See [[typography-system]] (`type.displayHero` through `type.statCompact`).

## 2. Spacing Scale (Base Unit: `4 dp`)

| Token | Value | Typical Use |
| :--- | :--- | :--- |
| `space.0` | `0 dp` | Flush edges |
| `space.1` | `4 dp` | Tight icon-text gap, inline badge padding |
| `space.2` | `8 dp` | Related element gap, chip spacing |
| `space.3` | `12 dp` | List-row inner vertical gap, compact card padding |
| `space.4` | `16 dp` | Standard screen horizontal margin (phone), card padding |
| `space.5` | `20 dp` | Comfortable hero card padding |
| `space.6` | `24 dp` | Section separation, modal/sheet padding |
| `space.8` | `32 dp` | Major screen block separation |
| `space.10` | `40 dp` | Empty state breathing room |
| `space.12` | `48 dp` | Large onboarding/hero vertical rhythm |

## 3. Layout Dimensions & Breakpoints

| Token | Value | Purpose |
| :--- | :--- | :--- |
| `layout.screenPaddingPhone` | `16 dp` | Horizontal page gutter on compact phones (`< 600 dp`) |
| `layout.screenPaddingTablet` | `24 dp` | Horizontal page gutter on tablets/foldables (`≥ 600 dp`) |
| `layout.contentMaxWidth` | `640 dp` | Centered readable column for forms/journals/foundation cards |
| `layout.gridMaxWidth` | `960 dp` | Max width for tablet multi-column dashboards/reports |
| `layout.breakpointCompact` | `< 600 dp` | Single-column phone layout, bottom navigation bar |
| `layout.breakpointMedium` | `600–839 dp` | Optional 2-column cards, adaptive navigation rail |
| `layout.breakpointExpanded` | `≥ 840 dp` | Spacious multi-pane / navigation rail layout |

## 4. Border Radii

| Token | Value | Usage |
| :--- | :--- | :--- |
| `radius.xs` | `6 dp` | Progress bars, tiny indicators |
| `radius.sm` | `10 dp` | Chips, compact tags, calendar day cells |
| `radius.md` | `14 dp` | Input fields, buttons, inner list rows |
| `radius.lg` | `18 dp` | Standard cards, metric cards, dialogs |
| `radius.xl` | `24 dp` | Hero summary card, bottom sheets (top corners), floating nav bar |
| `radius.full` | `999 dp` | Pill badges, avatars, circular icon buttons |

## 5. Borders

| Token | Value | Usage |
| :--- | :--- | :--- |
| `border.widthHairline` | `1.0 dp` | Default card outline, divider, subtle glass rim |
| `border.widthInput` | `1.5 dp` | Unfocused input (`border.strong`) |
| `border.widthFocus` | `2.0 dp` | Focused input / keyboard / accessibility highlight (`accent.primary`) |
| `border.dashedPlanned` | `1.5 dp` dashed | Visual cue for *planned* meal/workout items (non-color cue!) |

## 6. Elevation, Shadows & Blur

| Token | Dark Theme | Light Theme | Usage |
| :--- | :--- | :--- | :--- |
| `elevation.flat` | `0 dp` (border only) | `0 dp` (border only) | Standard cards, lists |
| `elevation.raised` | Border + subtle `#000000` @ `28%`, `y=4, blur=12` | `#0F172A` @ `6%`, `y=4, blur=12` | Floating cards, primary CTA subtle lift |
| `elevation.overlay` | `#000000` @ `45%`, `y=10, blur=24` | `#0F172A` @ `12%`, `y=10, blur=24` | Dialogs, bottom sheets, floating nav bar |
| `blur.glassSubtle` | `sigma 12 dp` (fallback: opaque `surface.elevated`) | `sigma 12 dp` (fallback: opaque `surface.elevated`) | Floating nav bar, hero card, modal sheet **only** |

## 7. Opacity Scale

| Token | Value | Usage |
| :--- | :--- | :--- |
| `opacity.full` | `1.00` | Default content |
| `opacity.glassDark` | `0.82` | Dark floating glass surface fill |
| `opacity.glassLight` | `0.86` | Light floating glass surface fill |
| `opacity.scrim` | `0.55` | Modal/dialog backdrop scrim |
| `opacity.pressedOverlay` | `0.12` | Ripple/pressed tint |
| `opacity.disabled` | `0.38` | Disabled foreground |

## 8. Animation Duration & Curves

| Token | Value | Usage |
| :--- | :--- | :--- |
| `motion.instant` | `0 ms` | Reduced-motion replacement / immediate toggles |
| `motion.fast` | `120 ms` | Button press feedback, checkbox/set toggle, micro chips |
| `motion.standard` | `220 ms` | Tab switch, card expand, inline state swap |
| `motion.emphasized` | `320 ms` | Bottom sheet enter, milestone card reveal, chart period morph |
| `motion.calm` | `450 ms` | Gentle progress-ring fill on screen entry (dismissible/interruptible) |
| `curve.standard` | `Curves.easeOutCubic` | General UI settle |
| `curve.enter` | `Curves.easeOutQuart` | Sheets/dialogs entering smoothly |
| `curve.exit` | `Curves.easeInCubic` | Crisp dismissal |

## 9. Icon Sizes

| Token | Value | Usage |
| :--- | :--- | :--- |
| `icon.xs` | `14 dp` | Inline status badge indicator |
| `icon.sm` | `18 dp` | Chips, secondary row metadata |
| `icon.md` | `22 dp` | Standard list leading icon, nav bar icon |
| `icon.lg` | `24 dp` | App bar action, button icon |
| `icon.xl` | `40 dp` | Empty/error/success state centerpiece icon |

## 10. Component Dimensions & Safe Areas

| Token | Value | Notes |
| :--- | :--- | :--- |
| `size.touchTargetMin` | `48 × 48 dp` | Meets both Android `48 dp` and iOS `44 pt` comfortably |
| `size.buttonHeightPrimary` | `52 dp` | Primary CTAs (comfortable gym/one-handed tap) |
| `size.buttonHeightCompact` | `44 dp` | Secondary inline actions (outer hit area padded to `48 dp`) |
| `size.inputHeightMin` | `52 dp` | Text inputs, dropdowns, search fields |
| `size.bottomNavHeight` | `68 dp` | Floating bottom nav bar (excluding bottom safe-area inset!) |
| `size.appBarHeight` | `56 dp` | Standard top app bar |
| `size.avatarSm / Md / Lg` | `32 / 44 / 72 dp` | Profile selector, league row, profile header |
| `safeArea.respectInsets` | Always | Wrap root bars, floating nav, bottom sheets, and full-screen workout controls with `SafeArea` / `MediaQuery.paddingOf(context)` + keyboard `viewInsets` |

## Related Documents

- [[color-system]]
- [[typography-system]]
- [[TOKEN_REFERENCE]]
- [[component-library-specification]]
- [[motion-and-animation-guidelines]]
