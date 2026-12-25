---
title: Development Conventions
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# Development Conventions

## Repository Layout

- `AGENTS.md` — Auto-discovered master instructions for Antigravity.
- `.agents/skills.json` — Registers `.antigravity/workflows/` as discoverable Antigravity skills.
- `.antigravity/{agents,context,rules,workflows}/` — Role guides, context summaries, rules, and reusable workflow skills.
- `docs/00-project-overview/` .. `docs/11-decisions/` — Authoritative project documentation and ADRs.
- `obsidian/` — Obsidian-compatible navigation dashboard and workspace notes (nested inside the enclosing vault; **no** separate `.obsidian/` folder here).
- `app/mobile/` — Reserved Flutter directory skeleton (currently `.gitkeep` only — **not initialized**).
- `assets/`, `design/`, `legal/`, `tools/`, `.github/` — Supporting skeletons (`.gitkeep` only).

## Documentation & Obsidian Conventions

- Use YAML frontmatter (`title`, `project`, `status`, `created`, `updated`, `tags`) on new `docs/` and `obsidian/` notes.
- Distinguish `Confirmed`, `Proposed`, and `Approved` accurately.
- Use path-qualified wikilinks for duplicate filenames (`[[Project/local projects/ASCEND App/docs/10-development-log/DEVELOPMENT_ROADMAP|...]]` vs. `[[Project/local projects/ASCEND App/obsidian/DEVELOPMENT_ROADMAP|...]]`).

## Shell & Environment Note

- Current shell environment is **Windows PowerShell 5.1** (use PowerShell cmdlets and `;`, not bash `&&` / `||` / POSIX-only flags).

## Execution Discipline

- Follow the 13-step Milestone Execution Protocol in `AGENTS.md` and the Git safety rules in `.antigravity/rules/12-git-and-github-safety.md`.
- Always report exact checks executed and never commit/push without explicit approval.
