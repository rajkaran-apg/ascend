---
name: documentation-update
description: >-
  Updates affected ASCEND Markdown documentation, Obsidian indexes, ADRs, and
  project state files while preserving link integrity and accurate status
  labels. Use after decisions, scope changes, or completed work.
---

# Workflow: Documentation Update

## Purpose

Keep ASCEND's `docs/`, `obsidian/`, and `.antigravity/context/` accurate, minimal, and internally consistent.

## Steps

1. **Identify affected documents:** Determine which specs, ADRs, indexes, checklists, changelog, milestone tracker, known issues, or context summaries are directly impacted by the change.
2. **Edit only relevant docs:** Avoid unnecessary rewrites or duplicating large sections across multiple files.
3. **Preserve status honesty:**
   - Keep `Confirmed`, `Proposed`, and `Approved` distinct.
   - Never mark unreviewed technical or legal items as `Approved`.
   - Keep legal planning disclaimers intact.
4. **Record decisions properly:** For significant architectural/technical choices, update `docs/11-decisions/ADR_INDEX.md`, `OPEN_TECHNICAL_DECISIONS.md`, and `obsidian/DECISION_LOG.md`.
5. **Check Obsidian integrity:** Verify wikilinks resolve cleanly and have zero ambiguous basenames (use vault-root paths for duplicate names such as `DEVELOPMENT_ROADMAP.md`). Do not touch the enclosing `.obsidian/` config or create a nested vault.
6. **Verify & report:** List updated files, link-check results, and any remaining documentation gaps.
