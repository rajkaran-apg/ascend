---
title: Product Principles
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - overview
---

# Product Principles

## Purpose

Establishes non-negotiable guiding principles for resolving trade-offs during feature design, UX writing, engineering, and prioritization.

## Core Principles (Confirmed)

1. **Offline First, Not Offline Fallback**
   Core workflows must be designed for zero connectivity from day one. Internet is never required to track, review, import local files, generate reports, or rank local profiles.

2. **Private by Default, Shared by Choice**
   Data stays on-device. No mandatory accounts, email, phone number, cloud backend, cloud AI, ads, or analytics SDKs. External sharing happens only via explicit user action.

3. **Truth Over Silent Assumptions**
   Separate *planned* from *actual* records. Never invent missing nutrition values, exercises, schedules, or sleep stages. Flag uncertainty clearly during Smart Import and analytics.

4. **Discipline Without Harm**
   Celebrate consistency, recovery, and balance. Never reward overtraining, undereating, extreme deficits, or excessive water intake. Treat planned rest days as valid discipline, not failure.

5. **User Control & Reversibility**
   Allow users to edit historical meals, workouts, hydration, sleep, and reflections, and automatically recalculate affected metrics and reports. Provide understandable backup, restore, and delete controls.

6. **Transparent, Explainable Rules**
   Recommendations, discipline streaks, achievements, and local league scores must be derived from clear, deterministic, documented local rules that users can inspect and trust.

7. **Calm, Premium Craft for Everyone**
   Visual polish (dark/light themes, tasteful liquid-glass-inspired surfaces, original characters) must always serve clarity, speed, and readability across ages ~12–65.

8. **Original Identity**
   Build distinctive ASCEND artwork, characters, and copy. Never imitate, copy, or include copyrighted anime characters, likenesses, or quotes without proper licensing.

## Decision Filter

When evaluating a new idea or trade-off, ask:
- Does it work completely offline?
- Does it keep user data on-device and under user control?
- Does it encourage safe, sustainable habits across ages 12–65?
- Is it transparent and reversible if the user makes a mistake?
- Does it keep the UI fast, legible, and calm?

If the answer to any of the first four is **no**, the feature must be redesigned or rejected.

## Related Documents

- [[PROJECT_VISION]]
- [[ARCHITECTURE_PRINCIPLES]]
- [[DESIGN_PHILOSOPHY]]
- [[PRIVACY_BY_DESIGN]]

## Open Questions

- How should product principles be enforced in PR/design reviews once implementation begins (see [[QUALITY_CHECKLIST]])?
