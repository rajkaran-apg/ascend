---
title: Rule — Testing and Quality Assurance
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 10 — Testing and Quality Assurance

- Write focused tests proportional to risk: prioritize pure domain math, historical edit recalculations, safe hydration/overtraining caps, deterministic Local League tie-breakers, Smart Import parsers, profile isolation, migrations, and backup/restore safety.
- Cover dark/light themes, dynamic font scaling, semantics, and empty/error states in widget tests for key screens.
- Verify core workflows completely offline (airplane mode) before milestone/release sign-off.
- Add regression tests when fixing bugs.
- Always distinguish **passed**, **failed**, **skipped**, and **not run** checks honestly.
- **Never** claim a test, build, or security check passed unless it was actually executed and its output inspected.
