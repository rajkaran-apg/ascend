---
title: Home Dashboard Wireframe
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - wireframe
  - home
  - milestone-8
---

# Home Dashboard Wireframe (`S-13` & `S-14`)

## Purpose

Defines the calm, glanceable default arrangement, card hierarchy, expandable sections, and key states for ASCEND's **Home Dashboard** without showing every metric at once.

## Default Card Hierarchy (Top → Bottom)

1. **Compact Header:** Greeting + active profile chip (tap → `S-10` Switcher) + today's date (`Fri, 25 Dec`).
2. **Hero Daily Focus Card *(optional subtle glass surface)*:** Single balanced progress ring (capped at 100%, honoring rest days) + concise consistency/discipline badge + optional one-line character note.
3. **Contextual Smart Import Banner *(early/empty users only — dismissible)*:** *"Have your own plan file? Import it privately on-device."* → `S-15`.
4. **Quick Actions Strip (Horizontal, 48 dp+ targets):** `+250 ml` · `Log meal` · `Start workout` · `Sleep` · `Reflect`.
5. **Core Today Cards (Concise, 1-Tap Expand / Tap-to-Open):**
   - **Workout Status Card** (or **Planned Rest Day** calm card, or *Resume active workout*!)
   - **Nutrition Summary Card** (*Actual vs. Planned* compact bars; marks `—` if macros unknown)
   - **Hydration Card** (compact ring + quick-add chips; stops bonus prompts once target met)
6. **Collapsible "More for Today" Section *(collapsed by default for low clutter)*:**
   - **Sleep & Recovery Summary** (duration + subjective rating or quick prompt)
   - **Upcoming Local Reminder** (next scheduled reminder + quick mute/open)
   - **Daily Reflection Shortcut** (*Not written yet* / *Saved*)
7. **Floating 5-Tab Bottom Navigation Bar.**

## Key Dashboard States

| State | Visual Presentation |
| :--- | :--- |
| **New User / Empty** | Welcoming greeting, calm empty progress ring (*"Start with one small win"*), prominent **Smart Plan Import** card + **Log water / Log meal / Create workout** actions |
| **Incomplete / Mid-Day** | Neutral progress bars (never harsh red warnings!), clear remaining planned items without shame |
| **Completed / Balanced** | Calm emerald `Balanced day` badge, capped 100% rings, optional gentle character celebration (zero excess bonus!) |
| **Planned Rest Day** | Workout card converts to dignified `REST DAY` card (*"Recovery is part of your plan"*); discipline ring stays preserved! |
| **Active Workout Running** | Compact persistent banner near top: *In progress: Upper Body · 14:22 — Resume* |
| **Offline** | Everything renders identically — **zero offline warning banners!** |

## Customization Sheet (`S-14`)
- Toggle card visibility (e.g., hide Sleep, hide Character note, show Upcoming Reminder).
- Reorder daily cards via accessible drag handles + Move Up/Down buttons (screen-reader friendly!).
- Keep `Reset to default layout` button.

## Low-Fidelity Wireframe
See detailed structured wireframe in `design/ui-ux/wireframes/02-home-and-smart-import.md` (`S-13`, `S-14`).

## Related Documents
- [[information-architecture]]
- [[design-principles]]
- [[component-library-specification]]
- [[02-home-and-smart-import]]
