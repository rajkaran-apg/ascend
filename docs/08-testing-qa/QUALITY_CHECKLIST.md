---
title: Quality Checklist
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
---

# Quality Checklist

## Purpose

Defines the reusable Definition of Done checklist for future feature PRs and milestone reviews. Items stay unchecked during Step 2 (documentation only).

## Product & Safety
- [ ] Works fully offline with zero mandatory network dependency.
- [ ] Honors active `profile_id` isolation and clean deletion.
- [ ] Does not reward overtraining, undereating, extreme deficits, or excessive hydration.
- [ ] Planned rest days are never marked or penalized as failures.
- [ ] Never silently invents nutrition, exercise, schedule, or sleep-stage values.
- [ ] Original IP and healthy plain-language copy used throughout.

## UX & Accessibility
- [ ] Dark and light themes both verified and legible.
- [ ] Dynamic font scaling tested without overflow or truncation.
- [ ] Screen-reader labels (`TalkBack` / `VoiceOver`) verified.
- [ ] Status conveyed via icon/text/pattern alongside color.
- [ ] Empty, populated, loading, and error/recovery states handled cleanly.
- [ ] Reduced-motion and reduced-transparency fallbacks considered.

## Engineering & Security
- [ ] Aligned with Clean Architecture boundaries and documented ADRs.
- [ ] Zero unapproved packages, ads, analytics, or cloud SDKs added.
- [ ] Historical edits recalculate affected summaries/reports/calendar/rankings.
- [ ] Sensitive values excluded from logs, notifications, and widgets.
- [ ] Unit, widget, and relevant integration tests added and passing.
- [ ] Documentation & changelog updated for behavioral changes.

## Related Documents

- [[TESTING_STRATEGY]]
- [[SECURITY_REVIEW_CHECKLIST]]
- [[RELEASE_CHECKLIST]]
- [[PRODUCT_PRINCIPLES]]

## Open Questions

- Which checks can be automated via CI pipelines under `.github/workflows/` once implementation starts?
