---
title: Rule — GoRouter Navigation
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 05 — GoRouter Navigation *(Provisional)*

> **Provisional:** Applies once GoRouter (`ADR-002`) is ratified and added to `app/mobile/`.

- Centralize route definitions and route names under `app/mobile/lib/app/routing/`.
- Guard profile-scoped routes cleanly: redirect to onboarding if no profile exists, or to unlock UI if the target profile has an optional PIN/biometric lock enabled.
- Never pass sensitive payloads (journal text, notes, encryption keys) inside route URLs or query strings — pass minimal IDs and read from scoped repositories.
- Support deep links from local notifications and home-screen widgets safely, respecting active profile and lock state.
- Ensure back-navigation behavior stays predictable on both Android and iOS, especially around active workout sessions and Smart Import review drafts.
