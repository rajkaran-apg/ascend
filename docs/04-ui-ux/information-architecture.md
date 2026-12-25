---
title: Information Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - ia
  - milestone-8
---

# Information Architecture

## Purpose

Defines ASCEND's complete information architecture, navigation tiers, home-dashboard vs. secondary placement rationale, and **core daily-use journey diagram**, aligned with [[navigation-design]] and [[NAVIGATION_ARCHITECTURE]].

## Complete Application Map (Main Navigation Diagram)

```mermaid
flowchart TB
    Launch["App Launch"] --> Check{"Onboarding Done?\nActive Profile?"}
    Check -- No --> Onb["First-Launch Flow\n(Splash → Welcome → Profile → Goals → Privacy → Done)"]
    Check -- Locked --> Lock["Profile Unlock Gate\n(PIN / Biometric)"]
    Check -- Ready --> Shell["Main 5-Tab Shell"]
    Onb --> Shell
    Lock --> Shell

    Shell --> T1["Tab 1: Home\n(Dashboard · Quick Actions · Smart Import Banner)"]
    Shell --> T2["Tab 2: Track\n(Nutrition · Hydration · Workouts · Sleep · Reflection)"]
    Shell --> T3["Tab 3: Calendar\n(Discipline Month · Day Detail · Rest Days)"]
    Shell --> T4["Tab 4: Insights\n(Reports/PDF/CSV · Achievements · Local League)"]
    Shell --> T5["Tab 5: More\n(Profiles · Smart Import · Settings · Backup · Privacy)"]

    T1 --> SI["Smart Plan Import\n(Full-Screen Focus Flow)"]
    T2 --> SI
    T5 --> SI
    T2 --> ActiveW["Active Workout Session\n(Full-Screen Focus Flow)"]
    T1 --> ActiveW
```

## Navigation Structure & Rationale

### Recommended Bottom Navigation (5 Tabs — Proposed)
1. **Home** — Calm daily status + instant quick-log actions + prominent new-user **Smart Plan Import** entry.
2. **Track** — Unified logging hub for the 5 daily pillars (`Nutrition`, `Hydration`, `Workouts`, `Sleep & Recovery`, `Daily Reflection`).
3. **Calendar** — Visual `Discipline Calendar`, planned rest days, and historical day drill-down.
4. **Insights** — `Reports & Analytics` (daily/weekly/monthly, exports), `Achievements`, and `Local League` (labeled `LOCAL`).
5. **More** — `Profiles`, `Smart Plan Import` (`ON-DEVICE`), `Notifications`, `Settings`, `Backup & Restore`, `Privacy & Security`, `About`.

*(On tablets `≥ 600 dp`, renders as a side `NavigationRail` with identical destinations.)*

### Home Dashboard vs. Secondary Navigation Placement

| Accessible Directly on Home (Daily High-Frequency) | Inside Secondary Tabs / Flows (Deep / Periodic) |
| :--- | :--- |
| Active profile chip (quick switch) | Full profile CRUD, lock config, delete profile |
| Compact daily progress & discipline cue | Full monthly calendar & historical editing |
| Nutrition summary + quick log / jump to meals | Food search, custom food creation, meal plan builder |
| Hydration ring + 1-tap quick-add (`+250 ml` etc.) | Hydration goal editor, reminder frequency, trends |
| Today's workout status / resume active session / rest badge | Exercise library, workout plan builder, workout analytics |
| Sleep & recovery quick check-in status | Detailed sleep logs & multi-week trends |
| **Smart Plan Import** prominent card (new/empty users) | Full Smart Import pipeline & draft review screen |
| Upcoming local reminder preview | Full notification schedules & quiet hours |
| Subtle daily reflection link & character note | Full journal editor, history, PDF/CSV export, Local League, Backup/Restore, Legal/About |

## Settings Navigation Hierarchy
- **Account-free Profile & Security:** Active Profile · Switch/Manage Profiles · Profile Lock (PIN/Biometric) · Privacy Shield
- **Preferences:** Appearance (System/Dark/Light) · Language *(provisional)* · Units (Metric/Imperial) · Character Mode (Standard/Minimal) · Dashboard Layout
- **Reminders:** Local Notifications Hub (Hydration, Workout, Meal, Sleep, Reflection, Quiet Hours)
- **Data Ownership:** Smart Plan Import · Export Reports (PDF/CSV) · Local Encrypted Backup · Restore Backup · Delete Profile
- **Information:** Privacy & Local Data Info · Terms & Disclaimers · OSS Licenses · About ASCEND & App Version

## Core Daily-Use Journey Diagram

```mermaid
flowchart LR
    Morning["Morning\nSleep Check-In + Water"] --> Plan["Check Today on Home\n(Workout or Rest Day + Planned Meals)"]
    Plan --> Day["Daytime\nConfirm Meals · Quick Water · Log Workout"]
    Day --> Evening["Evening\nDaily Reflection + Tomorrow Priority"]
    Evening --> Review["Calendar / Weekly Insights\n(Optional Backup / Export)"]
```

## Related Documents

- [[navigation-and-screen-inventory]]
- [[navigation-design]]
- [[home-dashboard-wireframe]]
- [[user-personas]]
