---
title: CI/CD Strategy
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - ci-cd
  - release
  - step-5
---

# CI/CD Strategy

## Purpose

Defines ASCEND's planned **GitHub Actions** CI/CD pipeline.

> **Current Readiness:** **No `.github/workflows/*.yml` files exist yet** — intentionally! Flutter has **not** been initialized, so adding Flutter workflows today would produce failing placeholder runs and unnecessary clutter.

## Readiness Assessment by Pipeline Stage

| Stage | Planned Check | Tool / Runner | Ready Now? | Enabled When |
| :--- | :--- | :--- | :--- | :--- |
| **1. Repo Hygiene (Optional Future)** | Markdown link check, secret scan (e.g., gitleaks), YAML/JSON validation | Linux (`ubuntu-latest`) | *Possible, not added yet* | Only if owner approves lightweight docs-CI |
| **2. Formatting Check** | `dart format --output=none --set-exit-if-changed .` | Linux (`ubuntu-latest`) | No | After Step 6 Flutter init |
| **3. Static Analysis** | `flutter analyze --fatal-infos` (agreed lints) | Linux (`ubuntu-latest`) | No | After Step 6 Flutter init |
| **4. Unit & Domain Tests** | `flutter test test/unit` | Linux (`ubuntu-latest`) | No | After unit tests exist |
| **5. Widget & Provider Tests** | `flutter test test/widget` (themes, scaling, semantics) | Linux (`ubuntu-latest`) | No | After UI screens exist |
| **6. Integration & DB Migration Tests** | Encrypted `sqlite3mc` DB, migrations, profile isolation, import safety | Linux / Emulator runner | No | After DB layer exists |
| **7. Dependency & License Review** | `dart pub outdated`, vulnerability check, OSS license inventory | Linux (`ubuntu-latest`) | No | After `pubspec.yaml` exists |
| **8. Android Build Verification** | `flutter build apk --release` / `appbundle` (test R8 + `sqlite3mc` hook + merged manifest audit!) | Linux (`ubuntu-latest`) | No | After Flutter init + spike |
| **9. iOS Build Verification** | `flutter build ios --no-codesign` (verify Xcode, `sqlite3mc` hook, `WidgetKit`, `PrivacyInfo.xcprivacy`) | **macOS (`macos-latest`)** | No | After Flutter init *(watch macOS runner minutes cost on private repos!)* |
| **10. Signed Releases / Store Deploy** | Signed AAB / IPA upload to Play Internal / TestFlight | Manual or protected release env | No | Pre-beta / v1.0 release |

## CI Security Rules (When Workflows Are Added)

- Pin third-party GitHub Actions to **full commit SHAs** (or trusted maintained major versions with review).
- Use minimal `permissions:` blocks (e.g., `contents: read` by default).
- Store signing keystores, passwords, and Apple certificates **exclusively** in encrypted GitHub Environment Secrets — never in repo files or PRs from forks.
- Keep **offline-first QA checks** (airplane mode, OEM battery reminders, TalkBack/VoiceOver, real-device `Argon2id` timing) in the manual real-device release checklist because CI emulators cannot replace physical hardware.

## Related Documents

- [[GITHUB_REPOSITORY_PROTECTION]]
- [[VERSIONING_STRATEGY]]
- [[ANDROID_RELEASE_PLAN]]
- [[IOS_RELEASE_PLAN]]
- [[ARCHITECTURE_TESTING_STRATEGY]]
