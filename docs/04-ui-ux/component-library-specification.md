---
title: Component Library Specification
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

# ASCEND — Component Library Specification

## Purpose

Defines appearance, states, sizing, behavior, and accessibility rules for ASCEND's reusable UI components **without implementing production Flutter code in Milestone 7**.

*Common rules for every component:* Use semantic tokens only ([[design-tokens]]), ≥ `48 × 48 dp` interactive hit area, dark/light parity, dynamic font scaling support, non-color status cues, and explicit `Semantics` labels.

## 1. Actions & Navigation

| Component | Purpose & Visual | States | Size / Layout | Behavior & Accessibility |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Button** | Main screen action (e.g., *Save meal*, *Approve draft*). Solid `accent.primary` fill, `accent.onPrimary` `type.labelLarge`, `radius.md` | Default, Pressed, Focused, Loading (spinner + label retained), Disabled | Height `52 dp`, min horizontal padding `20 dp` | Prevents double-tap while loading; semantic button role + busy state |
| **Secondary Button** | Supporting action (e.g., *Edit plan*, *Cancel*). Outlined `border.strong` (`1.5 dp`) or `accent.primaryContainer` tonal fill | Default, Pressed, Focused, Disabled | Height `48–52 dp` | Clear contrast on both themes; wraps text at 2× scaling |
| **Text Button** | Low-emphasis inline action (*Learn more*, *Skip*) | Default, Pressed, Focused, Disabled | Hit area ≥ `48 dp` | Never rely solely on thin low-contrast color |
| **Icon Button** | Compact action (back, add, edit, filter, menu) | Default, Selected, Pressed, Disabled | Hit area `48 × 48 dp`, icon `22–24 dp` | **Mandatory `tooltip` / `Semantics` label** |
| **Top Navigation Bar** | Screen title, optional back/profile chip, max 2 primary trailing actions | Scrolled opaque vs. flat top | `56 dp` + top safe area | Avoid crowded multi-icon bars |
| **Bottom Navigation Bar** | Primary 5-tab navigation (`Home`, `Track`, `Calendar`, `Insights`, `More`) — optional subtle floating glass pill w/ opaque fallback | Active (`accent.primaryContainer` pill + filled icon + label), Inactive (`text.secondary` + outlined icon) | `68 dp` + bottom safe area | **Always show concise text labels** (no icon-only mystery nav!) |
| **Tabs** | Sub-navigation inside `Insights` / `Nutrition` (`Planned` vs `Actual`, `Daily` / `Weekly` / `Monthly`) | Selected (filled indicator + bold text), Unselected | Height `44–48 dp` | Scrollable when translated text grows |

## 2. Surfaces & Data Display

| Component | Purpose & Visual | States | Size / Layout | Behavior & Accessibility |
| :--- | :--- | :--- | :--- | :--- |
| **Standard Card** | General content grouping; `surface.primary`, `1 dp border.subtle`, `radius.lg` | Static, Interactive (ripple + focus ring), Highlighted | Padding `16 dp` | Never nest > 2 card levels deep |
| **Metric / Stat Card** | Single KPI (calories, protein, water, sleep, sets) with `type.statCompact`/`displayStat` + unit + label + optional trend icon | Complete, Partial/Unknown (`—` + info tag), Planned, Rest | Min height `84 dp`, grows on large text | Tabular numerals; screen reader announces `"Protein: 142 grams of 150 grams"` |
| **Progress Indicator (Linear)** | Pillar adherence & import progress | Determinate, Indeterminate (parsing/exporting), Capped (`100%` neutral cap — no excess glow!) | Height `8 dp`, `radius.xs` | Pair with numeric label + percentage |
| **Progress Ring** | Hero daily hydration / balanced discipline ring | Empty, Partial, Complete, Planned Rest (calm neutral ring + rest icon), Excess Water (**stays visually capped at 100%**!) | `64–140 dp` diameter, `8–12 dp` stroke | Semantic percentage readout; avoid spinning glare |
| **Charts & Graphs** | Trends (`fl_chart`): bar, line, stacked adherence | Loaded, Empty (*"Log 2 days to see trends"*), Partial/Missing gaps (**broken line/gap — never fake `0`!**) | Aspect ratio `16:10` / min height `180 dp` | Use shapes/dashed strokes + labels alongside color; **accessible summary text + tabular view option** |
| **Calendar Cell** | Discipline Calendar day tile | Today (ring border), Active/Complete, Partial, **Planned Rest** (calm leaf/moon icon + `status.restDay`), Unlogged (neutral), Selected | Min `44–48 dp` target | Icon/dot/pattern distinguishes state without color alone; TalkBack reads date + full status |
| **Badge / Pill** | Status cues (`LOCAL`, `PLANNED`, `ACTUAL`, `NEEDS REVIEW`, `REST DAY`, `UNKNOWN`) | Solid tonal / Outlined dashed (`PLANNED`) | Min height `24 dp`, `radius.full` | Uppercase or short title text + optional `icon.xs` |
| **Chip** | Filter / quick-select (`+250 ml`, `Upper Body`, `This Week`) | Unselected, Selected (checkmark icon + tonal fill), Disabled | Visual `36 dp`, hit area `48 dp` | Selected state announced to screen readers |

## 3. Inputs & Forms

| Component | Purpose & Visual | States | Size / Layout | Behavior & Accessibility |
| :--- | :--- | :--- | :--- | :--- |
| **Input Field** | Text/numeric entry (weights, reps, quantities, reflection) | Empty, Focused (`2 dp accent.primary`), Filled, Error (`status.error` border + icon + helper text), Disabled | Min height `52 dp`, `radius.md`, `1.5 dp border.strong` | Persistent label above/floating (never placeholder-only!); right keyboard type (`decimal`/`number`); preserve value on error |
| **Search Field** | Offline catalog & reflection lookup | Empty, Active with clear button, No results | Min height `52 dp`, `radius.full` or `md` | Debounced local search; clear button ≥ `48 dp` |
| **Dropdown / Picker** | Units, meal slot, rest reason, report type | Closed, Open (uses accessible bottom sheet on mobile for long lists!), Error | Min height `52 dp` | Keyboard & screen-reader friendly option list |

## 4. Overlays & Feedback

| Component | Purpose & Visual | States | Size / Layout | Behavior & Accessibility |
| :--- | :--- | :--- | :--- | :--- |
| **Dialog** | Confirmations & concise warnings (delete profile, discard draft, passphrase loss warning) | Informational, Destructive (clear named action, e.g., *Delete profile*, never vague *OK*) | Max width `360 dp`, `radius.lg`, scrim `55%` | Focus trapped cleanly; Escape/back dismisses safely |
| **Bottom Sheet** | Quick log sheets, filters, score breakdown (*How Local League scoring works*), Smart Import item edit | Collapsed, Expanded, Drag-dismiss, Keyboard-adjusted | `radius.xl` top corners, drag handle, safe-area padding | Optional subtle glass; opaque fallback on reduced transparency |
| **Snackbar / Toast** | Transient confirmation (*Meal logged — Undo*) | Info, Success, Warning, Error (persistent until dismissed for critical failures) | Floating above bottom nav, `radius.md` | Supports **Undo** where safe; announced via live region |
| **Confirmation State** | Inline/modal check confirming completed action (backup saved, plan imported) | Complete | Clear summary count + next action | Brief calm animation (honors reduced motion) |

## 5. Domain-Specific Reusable Cards

| Component | Purpose & Visual Direction | Key Safety / UX Rule |
| :--- | :--- | :--- |
| **Profile Selector Card** | Alias, original character avatar, lock icon (if enabled), active indicator | Zero email/phone; explicit locked badge |
| **Achievement Card** | Original icon/emblem, title, transparent criteria, earned date or progress bar | Calm pride; zero shaming locked copy; healthy-only milestones |
| **Workout Card** | Title, exercise count, est. duration, planned vs. completed badge, rest-day variant | Dashed outline if *planned*; solid accent if *completed*; inline edit affordance |
| **Meal Card** | Meal slot, planned vs. actual rows, calories/macros (marking `—` if unknown), quick-copy/edit | **Visually separates Planned vs. Actual**; never fabricates missing macros |
| **Hydration Control** | Progress ring (`capped at 100%`), quick-add chips (`+200`, `+250`, `+500 ml`, custom), gentle target note | Stops encouraging bonus intake once healthy target is met! |
| **Empty State** | Original character cameo or calm icon, 1 short plain sentence, 1 clear primary CTA (e.g., *Import a plan* or *Log first meal*) | Welcoming, never blank or guilt-inducing |
| **Loading State** | Skeleton card placeholders (static when reduced motion) or labeled determinate progress (Smart Import / PDF export) | Never freeze screen with unlabeled spinner during long ops |
| **Error State** | Clear non-technical explanation, error icon + `status.error` tint, safe recovery button (*Retry*, *Restore backup*, *Cancel*) | Never dumps SQL stack traces or loses unsaved user input |

## Related Documents

- [[COMPONENT_SPECIFICATIONS]]
- [[design-tokens]]
- [[color-system]]
- [[accessibility-guidelines]]
- [[navigation-design]]
