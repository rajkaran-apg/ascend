---
title: ASCEND Navigation Design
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

# ASCEND — Navigation Design

## Purpose

Defines the visual navigation hierarchy, discoverability patterns, and adaptive Android/iOS layout rules aligned with [[NAVIGATION_ARCHITECTURE]] (`GoRouter` proposed routes). No detailed screen wireframes are produced in this milestone.

## Primary Navigation Structure (5-Tab Shell — Proposed)

| Tab | Icon Concept | Feature Areas Housed | Primary Goal |
| :--- | :--- | :--- | :--- |
| **1. Home** | Ascending spark / home | Home dashboard, today's quick summary, hydration quick-add, active workout resume, **new-user Smart Plan Import banner** | Calm 2-second daily check-in & fast logging |
| **2. Track** | Check-circle / list | **Nutrition**, **Hydration**, **Workouts**, **Sleep & Recovery**, **Daily Reflection**, plus **Smart Plan Import** button | Dedicated pillar hub for logging & editing plans |
| **3. Calendar** | Calendar grid | **Discipline Calendar**, planned rest days, day drill-down & streak explainer | Visualize sustainable consistency over time |
| **4. Insights** | Trend bars | **Reports & Analytics** (daily/weekly/monthly, PDF/CSV), **Achievements**, **Local League** (clearly labeled `LOCAL`) | Understand progress, export reports, celebrate balanced milestones |
| **5. More** | Profile/sliders | **Profiles** switcher, **Smart Plan Import**, **Settings** (theme, units, reminders, privacy/lock, backup/restore, characters, legal) | Manage profiles, data ownership, and app preferences |

*(On tablets / `≥ 600 dp`, adapt the bottom navigation bar cleanly into a left `NavigationRail` with the same 5 destinations.)*

## Making Smart Plan Import Highly Discoverable

Because users often arrive with their own coach/PDF/Excel/image plans, **Smart Plan Import** must be effortless to find without cluttering daily logging:
1. **Onboarding step:** Prominent optional card (*"Already have a meal or workout plan? Import it privately on-device."*).
2. **Home empty/early state:** Subtle dismissible banner card until the user either imports a plan or creates their first manual plan.
3. **Track hub action:** Always-visible secondary button / card inside Nutrition & Workouts plan views (*"Import plan file"*).
4. **More menu:** Permanent entry point with clear `ON-DEVICE` privacy pill.

## Visual Hierarchy & Reusable Layout Patterns

- **Consistent screen anatomy:** Safe top bar (concise title + active profile avatar chip) → optional period/segment control → scrollable padded content column (`maxWidth 640–960 dp`) → bottom safe spacing clearing the floating nav bar.
- **Full-screen focus flows (hide bottom nav):** Active workout session, Smart Import review & warning editor, Onboarding, Profile unlock gate, PDF report preview.
- **Consistent back behavior:** Standard Android predictive back & iOS swipe-back everywhere safe; unsaved-change confirmation on Smart Import draft edits or reflection forms.
- **Max depth target:** Every core action reachable in **1–2 taps** from Home or its parent tab.

## Related Documents

- [[NAVIGATION_ARCHITECTURE]]
- [[component-library-specification]]
- [[design-tokens]]
- [[DESIGN_REQUIREMENTS]]

## Open Questions

- Confirm **5 tabs** vs. consolidating to **4 tabs** (`Home`, `Track`, `Calendar`, `Insights` with `Profile/Settings` icon in top-right app bar — gives extra horizontal room for long translated labels!).
