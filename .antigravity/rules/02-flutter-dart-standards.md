---
title: Rule — Flutter and Dart Standards
status: Provisional
created: 2026-12-25
updated: 2026-12-25
---

# 02 — Flutter and Dart Standards *(Provisional)*

> **Provisional:** Applies once the Flutter/Dart stack (`ADR-001`) is formally approved and scaffolded.

- Use sound null safety and strict static analysis (`flutter analyze` with agreed lints) with zero unaddressed warnings.
- Keep widgets small, composable, and focused on presentation — move business rules into pure domain classes.
- Prefer immutable value objects and explicit typed failures over untyped maps or swallowed exceptions.
- Handle `loading`, `empty`, `error/recovery`, and `success` states explicitly on every async screen/widget.
- Avoid `print()` in app code; route diagnostics through a privacy-safe local logger that never records sensitive values.
- Use `const` constructors where appropriate and keep heavy parsing/crypto off the UI isolate.
- Do not bypass missing data by defaulting unknown nutrition/sleep metrics to `0` — represent unknowns explicitly.
