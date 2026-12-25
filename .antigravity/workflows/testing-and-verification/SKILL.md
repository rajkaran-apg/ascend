---
name: testing-and-verification
description: >-
  Identifies, runs, and accurately reports applicable ASCEND tests, static
  analysis, offline checks, and documentation validations. Use when verifying
  changes or checking milestone readiness.
---

# Workflow: Testing and Verification

## Purpose

Execute relevant verification checks and report honest, evidence-backed results.

## Steps

1. **Select applicable checks:** Match checks to what changed:
   - *Docs-only changes:* file presence, YAML frontmatter sanity, Obsidian link resolution, duplicate/contradiction checks, `git status`.
   - *Code changes (once app exists):* static analyzer, formatter check, unit tests, widget tests, relevant integration tests, release/offline/security checks as applicable.
2. **Execute checks:** Run only checks available and appropriate in the current environment; inspect actual exit codes and output.
3. **Classify every check explicitly:**
   - **Passed:** Executed and confirmed clean.
   - **Failed:** Executed with errors (include exact summary/output).
   - **Skipped:** Intentionally not run (state why).
   - **Not Run / Unavailable:** Cannot execute in current environment (e.g., iOS build on Windows, or no Flutter app yet).
4. **Never fabricate:** Never mark unrun tests as passed or hide warnings/failures.
5. **Recommend next action:** State whether the change is verified, blocked, or needs fixes before proceeding.
