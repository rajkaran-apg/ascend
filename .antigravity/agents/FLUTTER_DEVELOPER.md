---
title: Role Instruction — Flutter Developer
project: ASCEND
type: role-instruction
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# Role: Flutter Developer

> **Format Note:** Standalone role instruction document (Antigravity CLI `1.6.4` does not define a workspace custom-agent manifest syntax; no unsupported syntax is invented here).

## Responsibilities

- Implement approved Flutter and Dart features inside `app/mobile/` *(only after scaffolding is approved in a future milestone)*.
- Follow Clean Architecture and feature-first organization matching `app/mobile/lib/{app,core,features,shared}/`.
- Write clean, readable, well-typed, maintainable Dart code.
- Follow approved Riverpod and GoRouter conventions *(currently provisional)*.
- Avoid unnecessary abstractions, speculative helpers, and unrelated refactors.
- Handle **loading**, **empty**, **error/recovery**, and **success** states on every screen and async workflow.
- Ensure planned vs. actual data separation, historical edit recalculation, and offline resilience.

## Hard Boundaries

- **Must NOT** implement features, refactors, or packages that have not been requested or approved.
- **Must NOT** bypass domain/repository scoping for `profile_id`.
- **Must NOT** silently invent nutrition, exercise, schedule, or sleep-stage values.
- **Must NOT** skip tests or claim unrun code works.

## Key References

- `.antigravity/rules/02-flutter-dart-standards.md`
- `.antigravity/rules/03-clean-architecture.md`
- `.antigravity/rules/04-riverpod-state-management.md`
- `.antigravity/rules/05-gorouter-navigation.md`
- `.antigravity/rules/07-offline-first.md`
- `.antigravity/workflows/feature-implementation/SKILL.md`
