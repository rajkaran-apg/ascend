---
title: Flutter UI Implementation Handoff
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - flutter
  - handoff
  - milestone-9
---

# Flutter UI Implementation Handoff Specification

## Purpose

Implementation-ready bridge translating Milestones 7–9 into the initialized Flutter `3.50.4` / Dart `3.14.4` codebase (`app/mobile/`) **without writing production UI code in Milestone 9**.

## 1. Compatibility With Existing Foundation (`app/mobile/`)
- **Material library:** Use `package:material_ui/material_ui.dart` (`material_ui: ^1.1.0`, locked `1.14.0` in Flutter `3.50.4`).
- **State & routing:** Already installed — `flutter_riverpod ^3.5.0` & `go_router ^18.2.1`.
- **Clean Architecture target paths:**
  - `lib/app/theme/` → Upgrade `app_colors.dart`, `app_typography.dart`, `app_theme.dart`; add `ascend_theme_colors.dart` (`ThemeExtension`) + `app_spacing.dart` + `app_radii.dart`.
  - `lib/app/routing/` → Upgrade `app_router.dart` progressively as feature milestones land (`StatefulShellRoute` for 5 tabs + root navigator for `S-38` & `S-15`–`S-21`).
  - `lib/shared/components/` → Build the 24 reusable components strictly as approved milestones require them (zero premature unused widgets!).
  - `lib/features/<feature>/presentation/` → Screens & feature controllers consuming theme tokens only.

## 2. Design-Token → Flutter Mapping

| Spec Token | Flutter Mapping |
| :--- | :--- |
| `bg.base`, `surface.primary`, `accent.primary`, `text.primary`, `status.error` | `ThemeData.scaffoldBackgroundColor`, `ColorScheme.surface`, `primary`, `onSurface`, `error` |
| `surface.elevated`, `surface.glass`, `border.subtle`, `border.strong`, `text.muted`, `status.success/warning/info/restDay/planned/actual` | Immutable `AscendThemeColors extends ThemeExtension<AscendThemeColors>` |
| `type.*` | `TextTheme` built with bundled `Plus Jakarta Sans` + `Inter` (`FontFeature.tabularFigures()` helper for stats/timers) |
| `space.*`, `radius.*`, `motion.*` | `abstract final class` constants (`AppSpacing`, `AppRadii`, `AppMotion`) |
| Glass fallback | Helper widget `AscendGlassSurface` checking `MediaQuery.highContrastOf` / reduced-transparency setting → automatically swaps `BackdropFilter` for opaque `surfaceElevated`! |

## 3. Navigation Transitions & Theme Behavior
- **Theme switching:** `themeModeProvider` (`ThemeMode.system` default, switchable live to `dark` / `light`).
- **System overlays:** Match `AnnotatedRegion<SystemUiOverlayStyle>` (`light` icons in Dark, `dark` icons in Light).
- **Transitions:** `CustomTransitionPage` (`220 ms`, `Curves.easeOutCubic`) honoring `MediaQuery.disableAnimationsOf(context)`.

## 4. Asset & Dependency Requirements (Not Added Yet!)
- **Local fonts (`assets/fonts/`):** `Plus Jakarta Sans` (`600`, `700`), `Inter` (`400`, `500`, `600`) + `OFL.txt` licenses; optional `Noto Sans Devanagari` only if Hindi enabled (`OTD-018`).
- **Brand vector assets (`design/branding/` → `assets/icons/`):** Ascending Monolith app icon + adaptive/monochrome layers + Android flat white notification icon.
- **Original character art (`assets/characters/`):** Compact static WebP/PNG expression states (zero copyrighted IP!).
- **Future UI packages needed only when respective milestones start:** `fl_chart` (MIT) for reports/trends; optional `rive` (MIT runtime) only if animated characters are approved.

## 5. Implementation Acceptance Checklist (For Future Milestones)
- [ ] Zero raw hex color literals inside feature screens.
- [ ] Zero hardcoded font sizes ignoring OS `TextScaler` (tested at `1.0×`, `1.5×`, `2.0×`).
- [ ] Every icon-only button has `tooltip`/`Semantics` label.
- [ ] Dark & Light widget tests on every major screen & reusable component.
- [ ] Rest day, Planned vs. Actual, Unknown (`—`), and `LOCAL` league states verified grayscale-safe.

## Related Documents
- [[high-fidelity-ui-overview]] · [[screen-design-specifications]] · [[component-visual-specifications]] · [[responsive-layout-specification]] · [[APPLICATION_ARCHITECTURE]]
