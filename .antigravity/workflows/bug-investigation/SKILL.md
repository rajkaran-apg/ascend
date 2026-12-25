---
name: bug-investigation
description: >-
  Diagnoses bugs and unexpected behavior in ASCEND by reproducing, inspecting
  logs and code, finding the root cause, proposing a minimal fix, and adding
  regression coverage. Use when investigating errors, crashes, or regressions.
---

# Workflow: Bug Investigation

## Purpose

Find the true root cause of an issue and resolve it with the smallest safe change and regression test coverage.

## Steps

1. **Understand & reproduce:** Capture exact symptoms, platform/OS, offline state, active profile context, and reproduction steps (or note clearly if unable to reproduce).
2. **Inspect evidence:** Check relevant privacy-safe logs, stack traces, recent Git changes, and affected source files/tests before theorizing.
3. **Isolate root cause:** Form evidence-backed hypotheses and verify the exact cause (avoid guessing or symptom-patching).
4. **Propose minimal fix:** Describe the narrowest responsible change, affected files, potential side effects (e.g., historical recalculations, migrations, profile isolation), and regression test plan. Pause for approval if the fix is substantial or changes architecture/schema.
5. **Apply fix & regression test:** Fix only the root cause with zero unrelated refactoring, and add a focused test proving the bug stays fixed.
6. **Verify & report:** Run applicable tests, report exact results, document residual risks or follow-up items in `docs/10-development-log/KNOWN_ISSUES.md` if unresolved, and **stop**.
