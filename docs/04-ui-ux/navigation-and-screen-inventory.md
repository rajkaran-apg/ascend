---
title: Navigation and Screen Inventory
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - wireframe
  - inventory
  - milestone-8
---

# Navigation & Complete Screen Inventory

## Purpose

Master catalog of **all `60` planned screens/sheets** across ASCEND, assigning stable IDs (`S-01`–`S-60`), routes (proposed), owning tab/flow, and wireframe sheet references under `design/ui-ux/wireframes/`.

> **Simplification Check:** Several actions (e.g., `+250 ml` water, quick meal confirm, score breakdown, delete confirmation, rest-day toggle) use **in-place controls or bottom sheets/dialogs** instead of unnecessary full screens.

## Complete Screen Inventory (`60` Screens / Sheets)

### A. Launch, Onboarding & Profiles (`12`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-01` | Splash Screen | First & Returning Launch | `01-onboarding-and-profiles.md` |
| `S-02` | Welcome Screen | Onboarding | `01-onboarding-and-profiles.md` |
| `S-03` | Intro to ASCEND (3-Card Pager) | Onboarding | `01-onboarding-and-profiles.md` |
| `S-04` | Privacy & Local-Data Explanation | Onboarding / Settings | `01-onboarding-and-profiles.md` |
| `S-05` | Create Local Profile | Onboarding / Profiles | `01-onboarding-and-profiles.md` |
| `S-06` | Profile Customization (Avatar/Character/Units) | Onboarding / Profiles | `01-onboarding-and-profiles.md` |
| `S-07` | Optional Goals & Preferences | Onboarding (Skippable) | `01-onboarding-and-profiles.md` |
| `S-08` | Notification Permission Explainer | Onboarding / Notifications | `01-onboarding-and-profiles.md` |
| `S-09` | Initial Dashboard Setup & Ready | Onboarding Completion | `01-onboarding-and-profiles.md` |
| `S-10` | Profile Switcher / Manager | Top Bar / More | `01-onboarding-and-profiles.md` |
| `S-11` | Edit Profile & Lock Settings | Profiles | `01-onboarding-and-profiles.md` |
| `S-12` | Profile Unlock Gate (PIN / Biometric) | Launch / Switch Guard | `01-onboarding-and-profiles.md` |

### B. Home & Smart Plan Import (`9`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-13` | Home Dashboard | Tab 1 (`Home`) | `02-home-and-smart-import.md` |
| `S-14` | Dashboard Customization Sheet | Home | `02-home-and-smart-import.md` |
| `S-15` | Smart Plan Import Hub & Format Guide | Home / Track / More | `02-home-and-smart-import.md` |
| `S-16` | Import Validation & Extraction Progress | Smart Import (Full-Screen) | `02-home-and-smart-import.md` |
| `S-17` | Extracted Draft Review & Plan Type | Smart Import (Full-Screen) | `02-home-and-smart-import.md` |
| `S-18` | Edit Extracted Item Sheet | Smart Import | `02-home-and-smart-import.md` |
| `S-19` | Duplicate & Conflict Resolution Sheet | Smart Import | `02-home-and-smart-import.md` |
| `S-20` | Generated Schedule Preview & Approval | Smart Import (Full-Screen) | `02-home-and-smart-import.md` |
| `S-21` | Import Result / Error Summary | Smart Import | `02-home-and-smart-import.md` |

### C. Track Hub, Nutrition, Hydration & Workouts (`20`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-22` | Track Pillar Hub | Tab 2 (`Track`) | `03-core-tracking.md` |
| `S-23` | Nutrition Dashboard (Planned vs. Actual) | Track / Nutrition | `03-core-tracking.md` |
| `S-24` | Daily Food Log & History | Nutrition | `03-core-tracking.md` |
| `S-25` | Meal Plan List & Builder | Nutrition | `03-core-tracking.md` |
| `S-26` | Add / Search Local Food | Nutrition | `03-core-tracking.md` |
| `S-27` | Create / Edit Custom Food | Nutrition | `03-core-tracking.md` |
| `S-28` | Meal Item Details / Confirm / Edit Sheet | Nutrition | `03-core-tracking.md` |
| `S-29` | Nutrition Weekly/Monthly Summary | Nutrition / Insights | `03-core-tracking.md` |
| `S-30` | Hydration Dashboard | Track / Hydration | `03-core-tracking.md` |
| `S-31` | Hydration Goal & Entry Edit Sheet | Hydration | `03-core-tracking.md` |
| `S-32` | Hydration History & Trends | Hydration | `03-core-tracking.md` |
| `S-33` | Workout Dashboard & Plan List | Track / Workouts | `03-core-tracking.md` |
| `S-34` | Workout Plan Detail | Workouts | `03-core-tracking.md` |
| `S-35` | Create / Edit Workout Plan | Workouts | `03-core-tracking.md` |
| `S-36` | Exercise Library | Workouts | `03-core-tracking.md` |
| `S-37` | Exercise Detail | Workouts | `03-core-tracking.md` |
| `S-38` | Active Workout Session (incl. Rest Timer) | Workouts (Full-Screen) | `03-core-tracking.md` |
| `S-39` | Finish Workout Summary | Workouts | `03-core-tracking.md` |
| `S-40` | Workout History & Historical Edit | Workouts | `03-core-tracking.md` |
| `S-41` | Workout Analytics | Workouts / Insights | `03-core-tracking.md` |

### D. Sleep & Recovery, Reflection & Calendar (`7`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-42` | Sleep & Recovery Dashboard | Track / Sleep | `04-recovery-reflection-calendar.md` |
| `S-43` | Log / Edit Sleep & Recovery Sheet | Sleep | `04-recovery-reflection-calendar.md` |
| `S-44` | Sleep History & Trends | Sleep | `04-recovery-reflection-calendar.md` |
| `S-45` | Daily Reflection Editor (New / Edit) | Track / Reflection | `04-recovery-reflection-calendar.md` |
| `S-46` | Reflection History & Search | Reflection | `04-recovery-reflection-calendar.md` |
| `S-47` | Discipline Calendar (Monthly View) | Tab 3 (`Calendar`) | `04-recovery-reflection-calendar.md` |
| `S-48` | Calendar Day Detail & Rest-Day Toggle Sheet | Calendar | `04-recovery-reflection-calendar.md` |

### E. Insights, Achievements, Local League & Reports (`6`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-49` | Insights Hub | Tab 4 (`Insights`) | `05-insights-settings-states.md` |
| `S-50` | Achievements Dashboard & Categories | Insights | `05-insights-settings-states.md` |
| `S-51` | Achievement Detail Sheet | Achievements | `05-insights-settings-states.md` |
| `S-52` | Local League Overview & Rankings (`LOCAL`) | Insights | `05-insights-settings-states.md` |
| `S-53` | Local League Detail & Scoring Breakdown Sheet | Local League | `05-insights-settings-states.md` |
| `S-54` | Reports & Analytics Builder + Preview/Export | Insights | `05-insights-settings-states.md` |

### F. Notifications, Settings, Backup & Privacy (`6`)
| ID | Screen / Sheet | Flow / Parent | Wireframe Sheet |
| :--- | :--- | :--- | :--- |
| `S-55` | More Menu | Tab 5 (`More`) | `05-insights-settings-states.md` |
| `S-56` | Notifications & Quiet Hours Hub | Settings / Track | `05-insights-settings-states.md` |
| `S-57` | Settings (Theme, Language, Units, Characters) | More | `05-insights-settings-states.md` |
| `S-58` | Backup, Restore & Export Hub | More / Settings | `05-insights-settings-states.md` |
| `S-59` | Delete Profile Confirmation Dialog | Profiles / Settings | `05-insights-settings-states.md` |
| `S-60` | Terms, Disclaimers, Licenses & About ASCEND | Settings | `05-insights-settings-states.md` |

*Note: Common reusable overlay/system states (offline badge, permission-denied card, DB/corrupt-backup error recovery, interrupted operation prompt) are detailed in [[system-states-and-error-flows]] rather than inflating screen count.*

## Related Documents
- [[information-architecture]]
- [[WIREFRAME_INDEX]]
- [[NAVIGATION_ARCHITECTURE]]
