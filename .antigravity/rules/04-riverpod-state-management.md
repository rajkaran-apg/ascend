---
title: Rule — Riverpod State Management
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 04 — Riverpod State Management *(Provisional)*

> **Provisional:** Applies once Riverpod (`ADR-002`) is ratified and added to `app/mobile/`.

- Scope all user-data providers cleanly to the active `profile_id` so switching or deleting a profile invalidates cached state immediately and prevents cross-profile leakage.
- Keep providers small, focused, and easy to override in unit/widget tests.
- Trigger explicit invalidation of dependent aggregates (reports, discipline calendar, achievements, Local League, widget snapshot) whenever historical records are edited or deleted.
- Keep business rules inside domain use cases/services, not buried inside UI widget callbacks or bloated notifier methods.
- Avoid hidden side effects inside `build` methods; isolate mutations in explicit controller/notifier methods.
- Follow the exact installed Riverpod major version's conventions — do not mix legacy and modern APIs without justification.
