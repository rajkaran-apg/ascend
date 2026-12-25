---
title: Achievements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - features
---

# Achievements

## Purpose

Defines requirements for achievements and milestones that motivate sustainable discipline without pushing harmful behaviors.

## Confirmed Requirements

- **Offline milestone evaluation:** All achievement unlocks compute locally on-device.
- **Healthy behavior only:** Never create achievements rewarding overtraining, skipping rest days, extreme calorie restriction, drastic weight loss, or excessive water intake.
- **Rest-day friendly:** Consistency milestones must respect planned rest days rather than punishing recovery.
- **Transparent criteria:** Every achievement clearly explains how it is earned.

## Proposed Achievement Categories

| Category | Example Healthy Milestones | Guardrail |
| :--- | :--- | :--- |
| **Consistency** | First week logged, 30 balanced days (including planned rest) | No "zero rest days" badges |
| **Nutrition Habits** | Planned and logged meals calmly, edited/kept honest logs | No "lowest calories" badges |
| **Hydration** | Met personal target range consistently | Capped at healthy target — never reward chugging excess |
| **Training** | Completed planned sessions, tracked recovery alongside training | Cap weekly credit to avoid rewarding overtraining |
| **Recovery & Reflection** | Logged sleep check-ins, completed private reflections | Optional, non-punitive |
| **Ownership** | Completed first Smart Import review, created first encrypted backup | Encourages safe data ownership |

## Edge Cases

- If a historical record is edited or deleted so criteria are no longer strictly met, decide whether unlocked badges stay *earned* or recalculate cleanly (open question below).
- Respect reduced-motion settings during milestone unlock celebrations (see [[ANIMATION_GUIDELINES]]).

## Related Documents

- [[DISCIPLINE_CALENDAR]]
- [[LOCAL_LEAGUE_AND_RANKINGS]]
- [[MOTIVATIONAL_CHARACTERS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]]

## Open Questions

- Should achievements ever be *revoked* if a user deletes/edits an erroneous past entry, or stay locked once legitimately earned?
- Should achievement unlocks trigger motivational character commentary (toggleable)?
