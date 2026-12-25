---
title: Product Requirements Context
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# Product Requirements Context

Concise quick reference to confirmed functional, safety, and UX requirements. Check the authoritative specs before planning or implementing any feature.

## Non-Negotiable Product Rules

- **Offline-first:** All core workflows run without internet connectivity.
- **No forced registration:** No email or phone number required; multiple local profiles supported.
- **Nutrition:** Separate *planned* vs. *actual* meals; historical edits recalculate reports; never invent missing values.
- **Hydration:** Customizable goals/reminders; never reward excessive water intake.
- **Workouts & recovery:** Record full workout detail, support historical edits, offer transparent local rules-based suggestions, track sleep duration & subjective recovery without claiming sleep-stage sensing.
- **Calendar & rankings:** Rest days are never failures; Local League is clearly labeled **Local** (offline), caps safe behavior, and uses deterministic documented tie-breakers.
- **Smart Import:** Local-only parsing of supported formats (`PDF`, `DOCX`, `TXT`, `CSV`, `XLSX`, `JPG`, `PNG` — phasing open) into editable review drafts with flagged uncertainty/conflicts.
- **Reports:** Daily, weekly, and monthly analytics; separate + combined views; local PDF/CSV export with optional user-initiated sharing.
- **Identity & UX:** Original anime-inspired characters only; dark/light themes; tasteful accessible liquid-glass inspiration; ages ~12–65.

## Authoritative Docs

- `docs/01-requirements/FUNCTIONAL_REQUIREMENTS.md`
- `docs/01-requirements/NON_FUNCTIONAL_REQUIREMENTS.md`
- `docs/01-requirements/USER_JOURNEYS.md`
- `docs/01-requirements/FEATURE_REQUIREMENTS.md`
- `docs/05-features/` (14 individual feature specifications)
- `docs/04-ui-ux/` (design, theme, accessibility, animation guidelines)
