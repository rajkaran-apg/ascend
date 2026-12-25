---
name: milestone-completion
description: >-
  Closes out an ASCEND milestone by verifying requirements, running checks,
  reviewing Git changes, updating tracking docs, preparing a factual report,
  and stopping for owner approval before the next step.
---

# Workflow: Milestone Completion

## Purpose

Verify a milestone is genuinely complete, cleanly documented, and ready for owner review — without advancing automatically.

## Steps

1. **Verify requirements:** Compare delivered artifacts item-by-item against the milestone's explicit instructions and exclusions.
2. **Run verification checks:** Execute applicable checks via `testing-and-verification` (tests, link checks, format checks, `git status`, full diff check).
3. **Audit scope & safety:** Confirm no unrequested source code, unapproved dependencies, secrets, commits, or destructive edits were introduced.
4. **Identify incomplete work & risks:** Explicitly list anything unresolved, skipped, deferred, or requiring owner/legal/external review.
5. **Update milestone tracking (when within milestone scope):** Update `docs/10-development-log/MILESTONE_TRACKER.md`, `CHANGELOG.md`, `KNOWN_ISSUES.md`, `obsidian/PROJECT_STATUS.md`, and `.antigravity/context/CURRENT_PROJECT_STATE.md`. *(If the milestone strictly forbids modifying unrelated existing files, report pending updates instead.)*
6. **Deliver completion report:** Summarize delivered items, counts/paths, verification results, open issues, and Git state.
7. **Stop:** Wait explicitly for the project owner's approval before committing or starting the next milestone.
