---
title: Component Visual Specifications
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ui-design
  - components
  - milestone-9
---

# Reusable Component Visual Specifications (`24` Core Specs)

## Purpose

High-fidelity visual specs (exact dimensions, spacing, typography, Dark/Light colors, radius, elevation, icon placement, interaction states, accessibility) for ASCEND's reusable component library — extending [[component-library-specification]] with exact theme values.

## Visual Matrix

| Component | Dimensions & Spacing | Typography | Dark Appearance | Light Appearance | Radius / Elev / Icon | States & A11y |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Primary Button** | `52 dp` H, `20 dp` pad X | `labelLarge` (`14/600`) | `#60A5FA` fill, `#070C1A` fg | `#1D4ED8` fill, `#FFFFFF` fg | `14 dp`, flat/subtle raised, optional `18 dp` leading icon | Press `0.97` scale; focus `2 dp` ring; loading spinner keeps label; disabled `38%` fg |
| **2. Secondary / Text Button** | `48–52 dp` H (`48 dp` hit min) | `labelLarge` | `#131D3A` + `1.5 dp #4F6286`, `#F1F5F9` fg | `#FFFFFF` + `1.5 dp #6B7C93`, `#0F172A` fg | `14 dp`, flat | Text variant transparent bg + `#60A5FA`/`#1D4ED8` fg |
| **3. Standard Card** | `16 dp` pad, `12 dp` gap | `cardTitle` + `bodyMedium` | `#0B132B` + `1 dp #253252` | `#FFFFFF` + `1 dp #D5DEEA` + `5%` soft shadow | `18 dp`, flat | Interactive adds ripple + `2 dp` focus outline |
| **4. Metric Card** | Min `84 dp` H, `14 dp` pad | `statCompact` (tabular) + `caption` | `#131D3A` or `#0B132B` | `#FFFFFF` + `#D5DEEA` | `18 dp`, optional `18 dp` top-right icon | `—` for unknown + info label; announces value + unit + target |
| **5. Progress Ring** | `48–140 dp` Ø, `6–10 dp` stroke | `statCompact` centered | Track `#1B2748`, Fill `#60A5FA`/`#34D399`/`#38BDF8` | Track `#E2E8F0`, Fill `#1D4ED8`/`#047857`/`#0369A1` | Rounded caps | **Visually capped at 100%**; rest state `#94A3B8`/`#475569` + moon icon |
| **6. Progress Bar** | `8 dp` H | Paired `caption` numeric label | Track `#1B2748`, Fill accent | Track `#E2E8F0`, Fill accent | `6 dp`, flat | Dashed marker overlay indicates `PLANNED` target |
| **7. Chart Container** | Min `180–220 dp` H, `16 dp` pad | `caption` axes, `cardTitle` header | `#0B132B`, grid `#253252` | `#FFFFFF`, grid `#D5DEEA` | `18 dp` | Always includes legend + `View as table` button; gaps for missing days |
| **8. Input Field** | Min `52 dp` H, `14 dp` pad X | `bodyLarge` input, `caption` label | `#131D3A` + `1.5 dp #4F6286`, focus `#60A5FA` | `#FFFFFF` + `1.5 dp #6B7C93`, focus `#1D4ED8` | `14 dp`, flat | Persistent visible label; error `#FCA5A5`/`#B91C1C` + icon + text below |
| **9. Dropdown / Picker** | `52 dp` H | `bodyLarge` | Same as Input + trailing chevron | Same as Input + trailing chevron | `14 dp` | Long lists open accessible bottom sheet |
| **10. Search Field** | `52 dp` H | `bodyLarge` | `#131D3A` + `1.5 dp #4F6286` | `#FFFFFF` + `1.5 dp #6B7C93` | `999 dp` pill | Leading `20 dp` search + trailing `48 dp` clear button |
| **11. Tabs** | `44–48 dp` H | `labelLarge` | `#172554` pill, `#60A5FA` fg | `#DBEAFE` pill, `#1D4ED8` fg | `12 dp` | Scrollable when translated text grows |
| **12. Floating Bottom Nav** | `68 dp` H + `16 dp` margin | `11–12 sp` `600` concise label | Glass `rgba(19,29,58,0.82)` + `blur 12` (opaque fallback `#131D3A`) | Glass `rgba(255,255,255,0.86)` + `blur 12` (opaque fallback `#FFFFFF`) | `24 dp`, overlay shadow | Always labeled; `48 dp+` tap zone per tab |
| **13. Bottom Sheet** | `maxW 640`, `20–24 dp` pad | `sectionHeading` title | `#131D3A` (opt glass), scrim `55%` | `#FFFFFF` (opt glass), scrim `42%` | `24 dp` top, `36×4` handle | Keyboard lifts cleanly via `viewInsets` |
| **14. Dialog** | `maxW 360`, `24 dp` pad | `sectionHeading` + `bodyMedium` | `#131D3A` + `1 dp #253252` | `#FFFFFF` + `1 dp #D5DEEA` | `18 dp`, overlay shadow | Destructive button explicitly named (`Delete <Alias>`) |
| **15. Calendar Cell** | Min `44–48 dp` sq | `labelMedium` (day num) | Today `#60A5FA` ring; Rest `#94A3B8` moon; Balanced `#34D399` dot | Today `#1D4ED8` ring; Rest `#475569` moon; Balanced `#047857` dot | `10 dp` | Color + icon/pattern; full TalkBack date+status string |
| **16. Achievement Badge** | `16 dp` pad, `48 dp` emblem | `cardTitle` + `caption` | Unlocked `#172554`/`#A78BFA`; Locked `#0B132B` muted | Unlocked `#EDE9FE`/`#6D28D9`; Locked `#EEF2F7` muted | `18 dp` | Zero shaming locked copy; transparent criteria text |
| **17. Profile Avatar** | `32 / 44 / 72 dp` Ø | Initials `labelLarge`/`displayHero` | `#172554` ring + `#60A5FA` active border | `#DBEAFE` ring + `#1D4ED8` active border | `999 dp` | Optional tiny lock badge (`14 dp`) bottom-right |
| **18. Food Card** | `14 dp` pad | `cardTitle` + `statCompact` | Planned: dashed `#A78BFA`; Consumed: solid `#0B132B` | Planned: dashed `#6D28D9`; Consumed: solid `#FFFFFF` | `16 dp` | `PLANNED`/`CONSUMED` pill; `—` for unknown macros |
| **19. Workout Card** | `16 dp` pad | `cardTitle` + `bodyMedium` | Rest: `#94A3B8` moon; Active: `#172554` left stripe | Rest: `#475569` moon; Active: `#DBEAFE` left stripe | `18 dp` | Clear `Start` / `Resume` / `Edit` affordance |
| **20. Exercise Row** | Min `56 dp` H | `bodyLarge` + tabular prev ref | Divider `#253252`, check `#34D399` | Divider `#D5DEEA`, check `#047857` | Inline | Large `48 dp` set checkbox; zero swipe-only actions |
| **21. Hydration Control** | `48 dp` quick-add chips | `statCompact` + `labelMedium` | Sky `#38BDF8` accent | Sky `#0369A1` accent | `14 dp` chips | Neutral text above 100%; ring capped visually |
| **22. Notification Item** | Min `64 dp` H | `cardTitle` + `caption` | Tonal icon circle + switch | Tonal icon circle + switch | `16 dp` | Plain quiet-hour subtitle; `Open settings` if denied |
| **23. Empty State** | `32–40 dp` vertical pad | `sectionHeading` + `bodyMedium` | Calm `#8FA1BC` icon / cameo | Calm `#64748B` icon / cameo | Centered max `320 dp` | 1 friendly sentence + 1 clear primary CTA |
| **24. Loading / Error** | Inline or centered | `bodyMedium` | Skeleton `#131D3A`/`#1B2748` · Error `#FCA5A5` | Skeleton `#EEF2F7`/`#E2E8F0` · Error `#B91C1C` | `14–18 dp` | Determinate bar + Cancel for long ops; static under reduced motion |

## Related Documents
- [[component-library-specification]] · [[design-tokens]] · [[dark-theme-specification]] · [[light-theme-specification]] · [[14-components/MOCKUP_SPEC|Component Mockup Spec]]
