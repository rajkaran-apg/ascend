---
title: Rule — Offline-First Development
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 07 — Offline-First Development

- Every core feature (profiles, nutrition, hydration, workouts, sleep/recovery, reflection, calendar, achievements, Local League, Smart Import, reports, backups, notifications) must work with zero internet connectivity.
- Never require login, email, phone number, cloud backend, or online AI for core functionality.
- Never add advertising SDKs, third-party analytics SDKs, or silent background network calls by default.
- Ensure fonts, icons, motivational character assets, seed datasets, and report templates are bundled locally (subject to licensing review).
- Treat external sharing (PDF/CSV/encrypted backup) as strictly explicit, user-initiated OS actions.
- Keep Local League rankings unmistakably labeled as **Local** (on-device), never disguised as global online leaderboards.
