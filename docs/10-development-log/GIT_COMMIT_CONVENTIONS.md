---
title: Git Commit Conventions
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - git
  - step-5
---

# Git Commit Conventions

## Purpose

Establishes **Conventional Commits** (`v1.0.0` style) for ASCEND so history stays searchable, changelog-friendly, and clear for humans and AI assistants. Matches the existing initial commit `94eeab7` (`chore: initialize ASCEND project directory structure`).

## Format

```text
<type>(<scope>): <imperative summary>
```

*Scope is optional for cross-cutting repository changes (e.g., `chore: add root gitignore`).*

### Breaking Changes
Mark incompatible changes with `!` after the type/scope **and** explain clearly in the commit body footer:

```text
feat(database)!: change canonical weight storage to grams

BREAKING CHANGE: requires schema migration v2 -> v3 for stored workout weights.
```

## Allowed Commit Types

| Type | When to Use | Example |
| :--- | :--- | :--- |
| `feat` | New user-facing feature or capability | `feat(nutrition): add meal logging` |
| `fix` | Bug fix (correctness, crash, data integrity, security) | `fix(hydration): correct daily total calculation` |
| `docs` | Documentation, ADRs, Obsidian notes, README/templates | `docs(architecture): document database boundaries` |
| `refactor` | Structural code change without changing behavior | `refactor(profiles): simplify profile switching` |
| `test` | Adding or updating tests only | `test(workouts): add workout history tests` |
| `perf` | Measurable performance improvement | `perf(reports): optimize monthly aggregation` |
| `style` | Formatting, whitespace, lint-only tweaks (no logic change) | `style(theme): format color token definitions` |
| `build` | Build system, Gradle, Xcode, Dart build hooks | `build(android): exclude db from auto backup` |
| `ci` | GitHub Actions / automation workflows | `ci(flutter): add analyze and test checks` |
| `chore` | Maintenance, dependencies, repo configs, `.gitignore` | `chore(dependencies): update flutter packages` |
| `revert` | Reverting a previous commit | `revert: feat(league): revert experimental tie-break` |

## Recommended Scopes

Use concise lowercase feature/area names aligned with ASCEND's architecture:
- **Features:** `onboarding`, `profiles`, `home`, `nutrition`, `hydration`, `workouts`, `sleep`, `reflection`, `calendar`, `achievements`, `league`, `smart-import`, `reports`, `widgets`, `notifications`, `settings`, `characters`
- **Core / Repo:** `architecture`, `database`, `security`, `encryption`, `backup`, `theme`, `routing`, `state`, `i18n`, `dependencies`, `android`, `ios`, `github`, `obsidian`, `release`

## Commit Writing & Hygiene Rules

- **Imperative, present tense:** *"add meal logging"*, not *"added"* or *"adds"*.
- **Concise subject:** Aim for **≤ 72 characters**; lowercase start; no trailing period.
- **One logical change per commit:** Never mix unrelated refactors, dependency bumps, docs rewrites, and feature code in a single commit.
- **When to commit:** At verified, reviewable checkpoints (after passing relevant checks and reviewing `git diff --staged`).
- **Commit body:** Add a brief body when *why* isn't obvious (e.g., security trade-off, ADR reference, migration risk).
- **Never commit:** Secrets, `.env`, keystores, signing keys, real user databases, or unencrypted backups.

## Related Documents

- [[GIT_BRANCHING_STRATEGY]]
- [[AI_GIT_SAFETY_RULES]]
- [[VERSIONING_STRATEGY]]
- [[CHANGELOG]]
