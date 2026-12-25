# Contributing to ASCEND

Thank you for your interest in contributing to **ASCEND** (*Eat with discipline. Train with purpose. Become unstoppable.*).

> **Current Stage:** ASCEND is in pre-implementation planning and architecture setup (Step 5). Flutter has **not** been initialized yet and no application code exists.

---

## Development Expectations

- Follow ASCEND's core principles documented in `AGENTS.md` and `docs/`:
  - **Offline-first:** Core functionality must never require internet connectivity.
  - **Privacy by design:** No mandatory accounts, cloud AI, ads, or analytics SDKs.
  - **Health safety:** Never reward overtraining, undereating, or excessive hydration; honor rest days.
  - **Original IP:** Never add unlicensed anime characters, artwork, fonts, or quotes.
- Install/use tools matching the pinned project versions once the Flutter app is initialized (Step 6+).

## Branch Naming

Follow `docs/10-development-log/GIT_BRANCHING_STRATEGY.md`:

- `feature/<short-feature-name>` — new features
- `fix/<short-description>` — bug fixes
- `docs/<short-description>` — documentation changes
- `hotfix/<short-description>` — urgent release fixes

## Commit Conventions

Use **Conventional Commits** (`docs/10-development-log/GIT_COMMIT_CONVENTIONS.md`):

```text
<type>(<scope>): <imperative summary>
```

Examples:
- `feat(nutrition): add planned vs actual meal logging`
- `fix(hydration): cap healthy daily score at target`
- `docs(architecture): update backup container header notes`

Keep each commit focused on one logical change. Do not commit secrets, personal databases, or unencrypted backups.

## Pull Request Process

1. Create a focused branch from the agreed base branch.
2. Make minimal, well-scoped changes aligned with approved ADRs.
3. Run relevant checks/tests (or document explicitly what could not be run).
4. Update affected documentation / ADRs / `CHANGELOG.md` when behavior changes.
5. Open a PR using `.github/PULL_REQUEST_TEMPLATE/pull_request_template.md` and complete the review checklist honestly.

## Testing Expectations

- Add or update unit, widget, integration, offline, isolation, or security tests proportional to risk (`docs/08-testing-qa/ARCHITECTURE_TESTING_STRATEGY.md`).
- Never claim tests passed unless actually executed.

## Code Review Standards

Reviews verify correctness, Clean Architecture boundaries, profile data isolation, offline compatibility, security/privacy, accessibility (ages ~12–65), performance, and maintainability.

## Dependency Approval

Do **not** add packages, native plugins, fonts, icons, or datasets without checking maintenance status, platform compatibility, licensing, offline behavior, security implications, and binary-size impact (see `.antigravity/rules/13-dependency-management.md`).
