---
title: Versioning Strategy
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - release
  - step-5
---

# Versioning Strategy

## Purpose

Defines ASCEND's version numbering, build numbers, release tags, changelog practices, and rollback rules across app releases, database schemas, and backup containers.

## 1. Semantic Versioning (App Releases)

Format in future `pubspec.yaml`: **`MAJOR.MINOR.PATCH+BUILD`** (SemVer 2.0.0 + monotonically increasing build number).

| Segment | Meaning | Example |
| :--- | :--- | :--- |
| **`MAJOR`** | Incompatible major changes, major redesigns, or milestone launch (`1.0.0`) | `1.0.0 → 2.0.0` |
| **`MINOR`** | Backward-compatible new features (e.g., OCR Smart Import tier, home widgets) | `1.0.0 → 1.1.0` |
| **`PATCH`** | Backward-compatible bug fixes, security fixes, copy/a11y polish | `1.0.0 → 1.0.1` |
| **`+BUILD`** | Strict monotonically increasing integer for every store upload | `+1`, `+2`, `+3`… |

### Development, Alpha/Beta & Release Candidates
- **Development (`0.x.y`):** Pre-`1.0.0` internal milestones (e.g., `0.1.0+1` foundation, `0.2.0+2` MVP core).
- **Alpha / Beta:** `0.5.0-alpha.1+10`, `0.9.0-beta.1+20` (for internal/closed testing tracks).
- **Release Candidate:** `1.0.0-rc.1+30` (feature-frozen build under final QA, security, and legal verification).
- **Stable Release:** `1.0.0+31` (published only after passing [[RELEASE_CHECKLIST]]).

## 2. Android `versionCode` & iOS `CFBundleVersion`

- Flutter maps `MAJOR.MINOR.PATCH` to Android **`versionName`** and iOS **`CFBundleShortVersionString`**.
- Flutter maps **`+BUILD`** to Android **`versionCode`** (must strictly increase on every Google Play upload!) and iOS **`CFBundleVersion`** (must increase for every TestFlight/App Store train).
- **Rule:** Never reuse or decrement a build number once uploaded to Play Console or App Store Connect, even if a build is rejected or abandoned.

## 3. Independent Data Format Versions

Track separately from app marketing version so migrations stay exact:
1. **Database `schemaVersion` (integer):** Incremented on every Drift schema change ([[DATABASE_MIGRATION_STRATEGY]]).
2. **Backup Container Format Version (integer):** Header version inside `.ascendbak` archives ([[SECURE_BACKUP_ARCHITECTURE]]).

## 4. Release Tags & Changelog Practices

- **Git tag format (future releases only — no tags created now!):** Annotated tags matching app version, e.g., `v1.0.0`, `v1.0.0-rc.1`, `v1.0.1`, pointing directly at the verified release commit on `main`.
- **Keep tags immutable:** Never delete and move a published release tag — issue a new patch version instead.
- **Changelog (`CHANGELOG.md`):** Follow *Keep a Changelog* sections (`Added`, `Changed`, `Fixed`, `Security`, `Deprecated`, `Removed`). Move entries from `[Unreleased]` under `[X.Y.Z] - YYYY-MM-DD` when cutting a release.

## 5. Rollback & Recovery Considerations

- **Store apps cannot force-downgrade users:** Once a user installs a newer version (especially after a DB schema migration), you cannot simply revert their phone to an older APK/IPA!
- **Forward-fix preference:** Use staged rollouts (`5% → 20% → 50% → 100%`) so bad releases can be **halted** immediately, then ship a minimal `hotfix/*` patch release (`v1.0.1+XX`).
- **Pre-migration safety:** Local encrypted pre-migration DB snapshot + user `.ascendbak` backups protect against migration regressions.

## Related Documents

- [[CHANGELOG]]
- [[GIT_BRANCHING_STRATEGY]]
- [[GIT_COMMIT_CONVENTIONS]]
- [[CI_CD_STRATEGY]]
- [[RELEASE_CHECKLIST]]
- [[ANDROID_RELEASE_PLAN]]
- [[IOS_RELEASE_PLAN]]

## Open Questions

- Keep one unified `MAJOR.MINOR.PATCH+BUILD` across Android and iOS (recommended), allowing single-platform patch bumps only when strictly required?
