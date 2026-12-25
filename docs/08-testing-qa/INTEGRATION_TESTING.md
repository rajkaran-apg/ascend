---
title: Integration Testing
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
---

# Integration Testing

## Purpose

Defines planned end-to-end and persistence integration tests (`app/mobile/test/integration/` and `app/mobile/integration_test/`) validating real database, file, export, and multi-profile workflows.

## Priority Integration Scenarios

1. **Encrypted DB bootstrap & restart persistence:** Create records, close/reopen encrypted DB via mocked/real secure storage, confirm integrity and persistence.
2. **Schema migrations:** Upgrade seeded sample databases from every prior schema version without data loss or corruption.
3. **End-to-end historical edit recalculation:** Log meal/water/workout/sleep → view weekly/monthly report & calendar → edit past entry → confirm report, calendar, achievement, and Local League outputs update consistently.
4. **Multi-profile isolation:** Create Profile A and Profile B → populate distinct private records & reflections → switch profiles → assert zero state/data leakage → delete Profile A → verify Profile A data, caches, and notification IDs are removed while Profile B stays intact.
5. **Smart Import full pipeline:** Import local sample files (per supported format tier) → verify drafts created without mutating live tables → edit warning field → cancel (confirm cleanup) → re-import & approve (confirm atomic save).
6. **Backup & restore safety:** Create encrypted backup → verify wrong passphrase fails safely → verify tampered/truncated backup fails safely → restore valid backup into clean state → verify complete record fidelity.
7. **PDF & CSV export generation:** Export daily, weekly, and monthly reports (separate + combined) → confirm valid non-empty files generated offline, reflections excluded by default, temp files cleaned up.
8. **Optional profile lock:** Enable PIN/biometric lock → verify locked profile blocks direct access and masks widget snapshot.

## Related Documents

- [[TESTING_STRATEGY]]
- [[OFFLINE_TESTING]]
- [[SECURITY_TESTING]]
- [[BACKUP_AND_RESTORE]]

## Open Questions

- Which real Android and iOS hardware matrix should run full integration tests before release candidates?
