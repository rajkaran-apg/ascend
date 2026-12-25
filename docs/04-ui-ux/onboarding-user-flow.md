---
title: Onboarding User Flow
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - onboarding
  - milestone-8
---

# Onboarding User Flow

## Purpose

Defines both the **first-launch onboarding flow** (fast, calm, private, zero forced accounts) and the **returning-user launch flow**, covering `S-01`–`S-09` and `S-12`.

## First-Launch Flow Diagram

```mermaid
flowchart TB
    S01["S-01 Splash\n(Bootstrap + Check DB/Profile)"] --> S02["S-02 Welcome\n(ASCEND + Tagline + Get Started)"]
    S02 --> S03["S-03 Intro Pager (3 Short Cards)\nOffline · Balanced · Your Data"]
    S03 --> S04["S-04 Privacy & Local-Data\n+ Non-Medical Disclaimer Ack"]
    S04 --> S05["S-05 Create Local Profile\n(Display Alias Only — No Email/Phone)"]
    S05 --> S06["S-06 Customize Profile\n(Optional Avatar / Character / Units)"]
    S06 --> S07["S-07 Optional Goals\n(Skippable — Neutral Defaults)"]
    S07 --> S08["S-08 Notification Explainer\n(Skip or Enable → OS Prompt)"]
    S08 --> S09["S-09 Ready!\n(Quick Import CTA or Go to Home)"]
    S09 --> Home["S-13 Home Dashboard"]
```

## Step-by-Step Rules

1. **`S-01` Splash:** Initializes local bootstrap; never blocks on network. Transitions swiftly to Welcome (new) or Home/Unlock (returning).
2. **`S-02` Welcome:** Shows ASCEND wordmark, tagline (*Eat with discipline. Train with purpose. Become unstoppable.*), single **Get started** primary button, and optional secondary *Restore encrypted backup*.
3. **`S-03` Intro (3 Swipeable Cards, Skippable):** (1) *Works completely offline*, (2) *Discipline with balance & rest days*, (3) *Import your own plans privately*.
4. **`S-04` Privacy & Disclaimer:** Plain-language promise (*stored on this device, no account/ads/tracking*) + concise non-medical fitness disclaimer acknowledgment.
5. **`S-05` Create Local Profile:** Asks **only** for a display alias (e.g., *Alex* or *Raj*). **Zero** email, phone, password, or mandatory body measurements.
6. **`S-06` Profile Customization (Skippable):** Pick optional avatar / original character companion (or *Minimal Mode*) and preferred units (`metric` / `imperial`).
7. **`S-07` Optional Goals & Preferences (Skippable):** Optional gentle water goal, sleep target window, and focus pillars — **never** imposes aggressive weight-loss deficits, never requires disclosing sensitive health data, and **never** shames skipping.
8. **`S-08` Notification Permission Explainer:** Explains *why* reminders help (local only, quiet hours included) **before** invoking the OS permission dialog. Skipping keeps reminders cleanly off without nagging.
9. **`S-09` Dashboard Setup & Completion:** Shows warm confirmation with two clean exits: **Go to Home** (primary) or **Import a Plan First** (`S-15`, prominent secondary).

## Returning-User Launch Flow

```mermaid
flowchart LR
    Splash["S-01 Splash"] --> DBCheck{"Encrypted DB\n& Key OK?"}
    DBCheck -- Error --> Recover["Storage Recovery Screen\n(Retry / Restore Backup — Never Auto-Wipe)"]
    DBCheck -- OK --> ProfileCheck{"Active Profile\nLocked?"}
    ProfileCheck -- Yes --> Unlock["S-12 Unlock Gate\n(Biometric / PIN)"]
    Unlock -- Pass --> Home["S-13 Home"]
    ProfileCheck -- No --> MultiCheck{"Multiple Profiles?\nChooser Enabled?"}
    MultiCheck -- Yes --> Switch["S-10 Profile Switcher"]
    Switch --> Home
    MultiCheck -- No --> Home
```

## Critical Guardrails
- **No email/phone signup or cloud login.**
- **Total onboarding time:** Achievable in under 60 seconds using *Skip* on optional steps.
- **No unfinished-goal guilt:** Skipping `S-07` simply shows friendly inline *"Set when ready"* cues later.

## Related Documents
- [[profile-management-flows]]
- [[navigation-and-screen-inventory]]
- [[01-onboarding-and-profiles]]
