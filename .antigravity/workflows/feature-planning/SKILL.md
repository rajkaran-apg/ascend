---
name: feature-planning
description: >-
  Plans an ASCEND feature or milestone before any code is written. Use when asked
  to plan, scope, design, or break down a feature, checking requirements,
  dependencies, edge cases, expected files, and tests before awaiting approval.
---

# Workflow: Feature Planning

## Purpose

Produce a clear, reviewable implementation plan for a requested feature and wait for owner approval before editing code.

## Steps

1. **Read relevant requirements:** Inspect matching specs in `docs/01-requirements/`, `docs/05-features/`, `docs/06-security-privacy/`, `docs/07-legal-compliance/`, and `docs/11-decisions/`.
2. **Check current state & existing code:** Inspect `.antigravity/context/CURRENT_PROJECT_STATE.md`, `git status`, and any existing implementation inside `app/mobile/`.
3. **Check architecture & ADRs:** Confirm whether any required technical decision is still `Proposed`/`Open` in `docs/11-decisions/OPEN_TECHNICAL_DECISIONS.md`. Flag blockers instead of silently deciding.
4. **Identify dependencies:** List any packages, fonts, assets, or datasets needed and evaluate them against `.antigravity/rules/13-dependency-management.md`.
5. **Identify edge cases & safety guardrails:** Check offline-first behavior, `profile_id` isolation, historical edit recalculation, rest-day handling, hydration/overtraining caps, missing/unknown data, accessibility (ages ~12–65), and dark/light themes.
6. **Draft technical plan:**
   - Scope (included vs. explicitly excluded)
   - Proposed approach aligned with approved architecture
   - Exact list of files expected to be created or modified
   - Required unit, widget, integration, offline, and security tests
   - Documentation updates required
7. **Stop and wait for approval:** Present the plan clearly and do **not** write implementation code until the owner approves.
