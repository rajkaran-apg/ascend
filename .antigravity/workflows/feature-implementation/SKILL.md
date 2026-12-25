---
name: feature-implementation
description: >-
  Implements an approved ASCEND feature incrementally following repository
  architecture, privacy, offline-first, and testing rules. Use only after the
  feature scope and plan have been approved by the project owner.
---

# Workflow: Feature Implementation

## Purpose

Implement **only** an approved feature cleanly, incrementally, and safely without unrelated changes.

## Steps

1. **Confirm approval & check Git:** Verify the feature plan is approved and run `git status` so existing uncommitted work is never overwritten.
2. **Load applicable rules:** Review relevant files in `.antigravity/rules/` (architecture, database, offline-first, security, UI/UX, import handling, localization).
3. **Implement incrementally:**
   - Follow Clean Architecture boundaries and active `profile_id` scoping.
   - Keep *planned* vs. *actual* data separate and handle `loading`, `empty`, `error/recovery`, and `success` states.
   - Avoid unrelated refactoring, unapproved dependencies, or speculative abstractions.
4. **Add targeted tests:** Create focused unit, widget, or integration tests proportional to risk (edge cases, recalculations, isolation, themes/scaling).
5. **Verify:** Run applicable analyzer/build/test checks (or invoke the `testing-and-verification` workflow) and inspect real output.
6. **Update affected docs:** Note verified changes in relevant `docs/` / `obsidian/` files only when accurate.
7. **Report and stop:** List changed files, tests run with exact results, open questions/issues, and wait for the next instruction.
