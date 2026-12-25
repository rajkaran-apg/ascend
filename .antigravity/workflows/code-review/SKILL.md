---
name: code-review
description: >-
  Reviews proposed or changed ASCEND code across correctness, architecture,
  security, privacy, offline compatibility, performance, accessibility, and
  maintainability. Use when asked to review a diff, branch, PR, or feature.
---

# Workflow: Code Review

## Purpose

Perform a thorough, factual review of ASCEND changes without modifying code unless explicitly requested.

## Review Checklist

1. **Scope & Diff Inspection:** Inspect `git status` and the full diff. Flag unrequested changes, dead code, or unapproved dependencies.
2. **Correctness & Edge Cases:** Check planned vs. actual separation, historical edit recalculation, timezone/DST handling, unknown values (not coerced to `0`), deterministic tie-breakers, and error handling.
3. **Architecture:** Check feature-first Clean Architecture boundaries, domain purity, and adherence to approved ADRs (do not enforce `Proposed` rules as mandatory errors without noting status).
4. **Security & Privacy:** Check `profile_id` scoping, encryption/Keystore hygiene, zero hardcoded secrets, zero sensitive logs, untrusted import guards, CSV formula neutralization, permission minimization, and widget/notification privacy.
5. **Offline Compatibility:** Confirm zero mandatory network calls, cloud AI, ads, analytics SDKs, or hidden background uploads.
6. **Health Safety & IP:** Confirm no unsafe fitness incentives, rest-day penalties, false sleep-stage claims, or unlicensed IP/assets.
7. **Performance & Maintainability:** Flag unnecessary rebuilds, main-isolate heavy work, memory risks, missing cleanup, or over-engineering.
8. **Accessibility & UX:** Check dark/light theme parity, font scaling, touch targets, non-color cues, screen-reader labels, and reduced-motion respect.
9. **Tests & Reporting:** Confirm risk-appropriate tests exist. Report findings grouped by severity with exact file/line references and concrete fixes, without claiming unexecuted checks passed.
