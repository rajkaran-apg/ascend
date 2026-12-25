---
title: Git Branching Strategy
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

# Git Branching Strategy

## Purpose

Defines a clean, low-friction branching workflow tailored for a **solo developer using AI-assisted development**, with clear room to scale when future contributors join.

## Current Repository State (Inspected 2026-12-25)

- **Existing branches:** `main` (tracks `origin/main`) and **`Raj`** (currently checked out, tracks `origin/Raj`) — both at initial commit `94eeab7`.
- **No `develop` branch exists.**
- **No branches were created or switched in Step 5.**

## Evaluation: Should ASCEND Maintain a Permanent `develop` Branch?

| Option | Pros | Cons | Recommendation |
| :--- | :--- | :--- | :--- |
| **Option A — Lightweight Trunk-Based (`main` + short-lived branches)** | Minimal overhead for a solo dev, zero drift between `main` and `develop`, clean PR history, easy AI-assisted milestones | Requires keeping `main` stable via PR review & checks before merging | **Recommended now** |
| **Option B — Permanent `develop` Branch (Git Flow Lite)** | Separates ongoing integration from release-ready `main` | Extra merge ceremonies, sync overhead, and stale branch risk for a 1-person team | **Revisit later** if multiple contributors or simultaneous release lines emerge |

*Note regarding existing `Raj` branch:* Treat `Raj` as your current personal working branch (do **not** delete or rename without your approval). Going forward, you can either keep merging reviewed `Raj` / feature PRs into `main`, or adopt short-lived `feature/*`, `fix/*`, `docs/*`, `hotfix/*` branches off `main` once Step 2–5 changes are committed.

## Branch Taxonomy & Naming Rules

| Branch Pattern | Purpose | Branched From | Merges Into | Examples |
| :--- | :--- | :--- | :--- | :--- |
| `main` | Stable, verified, release-ready project state | — | — (protected) | `main` |
| `develop` *(Optional / Deferred)* | Ongoing integration (only if adopted later for multi-dev work) | `main` | `main` | `develop` |
| `feature/<short-name>` | New features or planned milestones | `main` | `main` | `feature/onboarding`, `feature/nutrition-tracking`, `feature/workout-logging`, `feature/smart-import` |
| `fix/<short-description>` | Non-urgent bug fixes | `main` | `main` | `fix/profile-data-isolation`, `fix/hydration-calculation` |
| `docs/<short-description>` | Documentation, ADRs, Obsidian updates | `main` | `main` | `docs/database-architecture`, `docs/release-guide` |
| `hotfix/<short-description>` | Urgent production fix for a released app version (e.g., data loss, security bug, crash) | Latest release tag / `main` | `main` (+ re-tag patch release) | `hotfix/backup-restore-crash` |
| `release/v<major>.<minor>` *(Future, only when needed)* | Final stabilization before a major store submission while new features continue | `main` | `main` (and tag) | `release/v1.0` |

## Branching & Merge Rules

- **Naming:** Lowercase kebab-case only (no spaces, underscores, or vague names like `test2` / `final-fix`).
- **One concern per branch:** Keep branches small and tied to a single feature, fix, or doc milestone.
- **Preferred merge strategy:** **Squash and merge** for multi-commit feature/fix branches (keeps `main` history linear, readable, and easy to revert!) — use **merge commit** only when preserving meaningful multi-step history (e.g., major release merges).
- **Conflict resolution:** Rebase or merge latest `main` locally; read and resolve conflicts carefully — **never** blindly accept "ours" or "theirs" (see [[AI_GIT_SAFETY_RULES]]). Re-run checks after resolving.
- **Branch cleanup:** Delete short-lived feature/fix/docs branches after merge (manually or via GitHub's *Automatically delete head branches* setting).
- **Hotfix rule:** Keep hotfixes strictly minimal (fix + regression test + patch version bump + changelog). Never sneak new features into a hotfix.

## Related Documents

- [[GIT_COMMIT_CONVENTIONS]]
- [[AI_GIT_SAFETY_RULES]]
- [[GITHUB_REPOSITORY_PROTECTION]]
- [[VERSIONING_STRATEGY]]

## Open Questions

- Keep `Raj` as a personal integration branch or transition to short-lived `feature/*` / `docs/*` branches off `main` after committing Steps 2–5?
- Adopt permanent `develop` later only when a second contributor joins?
