---
title: Rule — Database and Migration Management
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 06 — Database and Migration Management *(Provisional)*

> **Provisional:** Concrete schema, isolation model (`OTD-002`), and encryption binding (`OTD-001`) remain pending ADR approval.

- Do not create finalized production schemas before `ADR-003`, `ADR-004`, and `ADR-005` are approved.
- Enforce explicit `profile_id` ownership on every user-owned record (and verify isolation in tests regardless of single-DB vs. per-profile-DB choice).
- Separate *planned* records (meal plans, workout templates) from *actual* records (consumed meals, completed sessions).
- Use parameterized queries exclusively — never concatenate user or imported strings into SQL.
- Execute multi-table writes (Smart Import commit, historical edit recalculations, profile deletion, backup restore swap) atomically inside transactions.
- Increment `schemaVersion` for every schema change and write forward-migration tests from prior versions; never destructively wipe user data on upgrade.
- Store canonical base units and timezone-safe calendar day attribution so historical reports remain consistent across edits, unit toggles, and travel.
