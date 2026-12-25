---
title: Rule — Clean Architecture and Feature Boundaries
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 03 — Clean Architecture and Feature Boundaries *(Provisional)*

> **Provisional:** Aligns with `ADR-002` (proposed) and the Step 1 `app/mobile/lib/` skeleton.

- Organize code feature-first under `app/mobile/lib/features/<feature>/`, keeping app bootstrap/routing/theme in `app/`, cross-cutting infra in `core/`, and reusable building blocks in `shared/`.
- Maintain strict dependency direction: `presentation` → `domain` ← `data`.
- Keep `domain/` pure Dart (no Flutter UI, Drift/SQLite, or OS plugin imports).
- Place platform APIs (notifications, file pickers, encryption, biometrics, widgets, share sheet) behind narrow interfaces in `core/` or `domain/` for testability.
- Keep cross-feature communication explicit through domain query interfaces or shared contracts — avoid tangled direct imports between feature `data/` layers.
- Use lightweight structure for tiny modules; do not create empty boilerplate layers that add zero value.
