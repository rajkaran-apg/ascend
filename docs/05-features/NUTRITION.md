---
title: Nutrition
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Nutrition

## Purpose

Defines requirements for ASCEND's offline nutrition planning and meal tracking feature.

## Confirmed Requirements

- **Separate planned vs. actual meals:** Planned meals represent intended nutrition; actual consumed logs represent reality. Changing a plan must not silently rewrite history, and logging a deviation must not corrupt the meal plan.
- **Editable food entries & quantities:** Users can add, edit, or delete foods and quantities (both today and historically).
- **Historical report recalculation:** Editing a past meal entry accurately recalculates daily, weekly, monthly, discipline, and combined reports.
- **Zero silent invention:** Never fabricate calories, macros, or micronutrients when importing plans or encountering incomplete custom entries — flag missing data clearly.
- **Healthy framing:** Avoid promoting extreme undereating, punitive guilt language, or unsafe calorie-deficit goals (especially critical given ages ~12–65).

## Proposed Capabilities

- Reusable meal templates and daily meal plans (breakfast, lunch, dinner, snacks, custom slots).
- Bundled offline seed food catalog + user-created custom foods/recipes (source/licensing of seed data TBD — see [[INTELLECTUAL_PROPERTY_GUIDELINES]]).
- Copy-from-plan action to turn a planned meal into an actual log with quick quantity tweaks.
- Metric/imperial unit display backed by canonical storage units.
- Daily macro/calorie summary progress with neutral visual cues when targets are approximate or partially logged.
- Optional notes per meal (e.g., hunger/energy context).

## Key Edge Cases

- Food entry edited later inside the catalog: past logged meals should preserve snapshot values by default unless the user asks to update history.
- Partial nutrition info (e.g., calories known, protein unknown): display clearly as *unknown/incomplete* rather than pretending it is `0`.
- Zero-entry days vs. explicitly fasted/skipped days vs. unlogged days must be distinguishable.

## Related Documents

- [[DATA_MODEL_REQUIREMENTS]]
- [[SMART_IMPORT]]
- [[ANALYTICS_AND_REPORTS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]
- [[CHILD_SAFETY_REQUIREMENTS]]

## Open Questions

- Which verified, license-compatible offline food nutrition dataset (especially covering Indian & common global foods) should be evaluated?
- Should micronutrient tracking be included in v1.0 or deferred in favor of clean calories + protein/carbs/fats + fiber?
- Should goal calculation formulas require age-appropriate guardrails for users aged 12–17?
