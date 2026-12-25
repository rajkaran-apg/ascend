---
title: Rule — Dependency Management
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 13 — Dependency Management

Before proposing or adding **any** package, plugin, font, icon pack, dataset, or native library, check and report:

1. **Necessity:** Does an existing dependency or small clean helper already solve the problem?
2. **Maintenance:** Is it actively maintained with recent releases and responsive issue triage?
3. **Compatibility:** Does it work with the target Flutter/Dart, Android, and iOS versions?
4. **Licensing:** Are commercial mobile distribution, attribution, and copyleft obligations acceptable?
5. **Platform support:** Any gaps between Android and iOS (or Windows build tooling)?
6. **Offline behavior:** Does it operate fully offline without hidden network calls, telemetry, or cloud endpoints?
7. **Security & size:** What native permissions, binary-size increase, or attack surface does it introduce?

- Do **not** install packages without explicit approval during the relevant implementation milestone.
- Record license/attribution entries for approved packages and bundled assets (see `docs/07-legal-compliance/INTELLECTUAL_PROPERTY_GUIDELINES.md`).
