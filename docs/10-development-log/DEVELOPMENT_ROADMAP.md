---
title: Development Roadmap
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - roadmap
  - step-4
---

# Development Roadmap

## Purpose

Defines the staged, milestone-based roadmap for taking ASCEND from initial skeleton to public release. Timelines are **not yet committed**; stages represent logical sequencing.

> See also the Obsidian workspace summary view: [[Project/local projects/ASCEND App/obsidian/DEVELOPMENT_ROADMAP|Obsidian Development Roadmap]].

## Phased Roadmap

| Stage | Focus | Status | Key Exit Criteria |
| :--- | :--- | :--- | :--- |
| **Step 1** | Repository & directory skeleton | Completed (`94eeab7`) | Clean directory structure created |
| **Step 2** | Documentation & Obsidian foundation | Completed (uncommitted) | 72 `docs/` + 9 `obsidian/` Markdown files verified |
| **Step 3** | Antigravity AI instructions, rules & workflows | Completed (uncommitted) | `AGENTS.md`, `.agents/skills.json`, 6 role guides, 15 rules, 7 workflows, 6 context docs |
| **Step 4** | Complete technical architecture design & ADRs | Completed (pending owner review) | Tech matrix, layer/module/DB/security/state/nav/import/analytics/platform/testing docs + 15 ADRs (`3` Accepted, `12` Proposed) |
| **Step 5** | Professional Git & GitHub workflow setup | **Current (pending owner review)** | `.gitignore`, `.gitattributes`, `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, PR/Issue templates, branching/commit/safety/backup/protection/CI docs (no CI enabled yet; no GitHub settings modified) |
| **Step 6** | Owner ADR review, technical spikes & Flutter foundation | Not Started | Approve `Proposed` ADRs, run `drift` + `sqlite3mc` + `Argon2id` spike, scaffold Flutter app, routing, theme, encrypted DB, profiles |
| **Step 7** | Core tracking pillars (MVP) | Not Started | Onboarding, Nutrition (planned vs. actual), Hydration, Workouts, Discipline Calendar, local notifications |
| **Step 8** | Recovery, reflection & gamification | Not Started | Sleep & recovery, Daily reflection, Achievements, deterministic Local League, motivational characters |
| **Step 9** | Smart Import, reports & backup | Not Started | Phased local Smart Import drafts, daily/weekly/monthly PDF/CSV export, `.ascendbak` encrypted backup/restore |
| **Step 10** | Widgets & polish | Not Started | Android/iOS home-screen widgets, animation polish, full accessibility & performance tuning |
| **Step 11** | QA, security & legal sign-off | Not Started | All 14 test categories, airplane-mode audit, threat/security checklist, counsel review (DPDP, child safety, disclaimers, IP) |
| **Step 12** | Beta & public release | Not Started | Closed beta feedback, store declarations, staged Android/iOS rollout |

## Related Documents

- [[MILESTONE_TRACKER]]
- [[OPEN_TECHNICAL_DECISIONS]]
- [[ADR_INDEX]]
- [[ARCHITECTURE_REVIEW]]
- [[PROJECT_SCOPE]]
- [[PROJECT_STATUS]]
