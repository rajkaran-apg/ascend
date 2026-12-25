---
description: Master AI project instructions for ASCEND (offline-first Flutter fitness, nutrition, hydration, discipline, and personal development app).
---

# ASCEND — Master Project Instructions

## Project Identity

- **Project:** ASCEND
- **Tagline:** *Eat with discipline. Train with purpose. Become unstoppable.*
- **Application:** Premium, offline-first fitness, nutrition, hydration, discipline, and personal development mobile application.
- **Platforms:** Android and iOS (shared codebase — proposed).
- **Primary Technology:** Flutter and Dart (proposed, pending Step 3+ approval/validation).

---

## 1. Source of Truth (Priority Order)

When guidance conflicts, follow this strict priority order:

1. Explicit instructions from the project owner.
2. Approved architecture decisions (`docs/11-decisions/`) and approved requirements.
3. Current project documentation (`docs/`, `obsidian/`).
4. Existing implemented code and tests *(none exist yet)*.
5. Proposed technical recommendations.

If current documentation conflicts with an explicit instruction, **stop and explain the conflict** instead of silently choosing one. Never invent requirements, completed work, certifications, or test results.

---

## 2. Core Principles

### A. Development Philosophy
- Work **milestone by milestone** and complete only the task explicitly requested.
- Never attempt to implement the whole application in one operation.
- Never skip a milestone without explicit owner approval.
- Inspect before modifying → plan before implementing → implement incrementally → verify after implementation → report what changed → **stop**.

### B. Technical Direction (Proposed Until Reviewed)
- Planned stack: Flutter & Dart, Riverpod, GoRouter, Clean Architecture (feature-first), Drift + SQLite, maintained local DB encryption, platform-secure key storage (`Android Keystore` / `Apple Keychain`), local notifications, local PDF/CSV report generation.
- Do **not** install or introduce any package without checking: maintenance status, compatibility, licensing, platform support, offline behavior, security implications, and whether an existing dependency already solves the problem.
- Treat proposed decisions as **provisional** until reviewed and approved via ADR.

### C. Offline-First Requirement
ASCEND must remain fully functional without internet access. **Never** introduce:
- Mandatory cloud authentication, cloud databases, or online AI services.
- Mandatory internet connectivity for core functionality.
- Advertising SDKs or third-party analytics SDKs by default.
- Automatic or silent user-data uploads.

All external data sharing must be explicit and user-initiated.

### D. Privacy & Security
- Apply privacy-by-design across every feature and data boundary.
- Keep local profile records strictly isolated.
- Encrypt sensitive local data appropriately and protect keys via platform-secure storage.
- Never hardcode secrets, keys, salts, or passphrases.
- Never log passwords, PINs, tokens, encryption keys, journal text, or sensitive personal data.
- Validate imported files and treat all imported documents as **untrusted input**.
- Request least-privilege permissions only when needed in context.
- Never claim security guarantees without verified evidence.

### E. Health & Fitness Safety
- Do not create medical diagnoses or present suggestions as medical advice.
- Never reward excessive hydration, undereating, extreme deficits, or overtraining.
- Respect recovery and planned rest days (never treat rest days as failures).
- Keep health-related calculations, recommendations, and Local League scoring transparent and deterministic.
- Clearly surface limitations, uncertainty, and missing data — never silently invent values.

### F. Copyright & Intellectual Property
- Maintain an original ASCEND brand identity and original anime-inspired motivational characters.
- Do not copy copyrighted anime characters, art, likenesses, or quotes without documented rights.
- Verify licenses before adding external fonts, icons, artwork, sounds, datasets, or packages.

### G. Accessibility & UX
- Support full dark and light theme parity.
- Prioritize readable typography, dynamic font scaling, accessible contrast, and comfortable touch targets across ages approximately **12–65**.
- Avoid unnecessary visual complexity; keep liquid-glass accents legible with high-contrast fallbacks.
- Keep animations purposeful and honor reduced-motion preferences.

---

## 3. Git & GitHub Safety Rules

- Always inspect `git status` before making changes.
- Never discard uncommitted user work.
- Never run destructive Git commands, force-push, or rewrite history without explicit owner approval.
- Never commit or push without explicit owner approval.
- Never modify remotes, repository visibility, branch protection, or GitHub settings without permission.
- Never commit secrets, private files, keystores, or generated sensitive data.
- Review the full diff before proposing any commit.

*(Full rule: `.antigravity/rules/12-git-and-github-safety.md`.)*

---

## 4. Milestone Execution Protocol

Every future development task follows this sequence:

1. Understand the requested milestone.
2. Inspect relevant project files.
3. Read relevant documentation.
4. Identify scope and exclusions.
5. Prepare an implementation plan.
6. Identify files expected to change.
7. Wait for approval when the task is substantial or changes architecture.
8. Implement only the approved scope.
9. Run relevant tests and checks.
10. Review the resulting diff.
11. Update documentation if necessary.
12. Report completion and unresolved issues.
13. **Stop.** Never continue automatically into the next milestone.

---

## 5. Project AI Workspace Index (Read On Demand)

> Note: Antigravity auto-discovers this root `AGENTS.md` and the workflows registered via `.agents/skills.json`. Read the linked `.antigravity/` files on demand when relevant to the task.

- **Context (`.antigravity/context/`):**
  - `ASCEND_PROJECT_CONTEXT.md` · `TECHNOLOGY_CONTEXT.md` · `PRODUCT_REQUIREMENTS_CONTEXT.md`
  - `SECURITY_PRIVACY_CONTEXT.md` · `DEVELOPMENT_CONVENTIONS.md` · `CURRENT_PROJECT_STATE.md`
- **Role Guidelines (`.antigravity/agents/`):**
  - `PROJECT_ARCHITECT.md` · `FLUTTER_DEVELOPER.md` · `DATABASE_AND_SECURITY_SPECIALIST.md`
  - `UI_UX_DESIGNER.md` · `QA_AND_TESTING_SPECIALIST.md` · `DOCUMENTATION_SPECIALIST.md`
- **Development Rules (`.antigravity/rules/`):**
  - `01-general-development.md` · `02-flutter-dart-standards.md` *(provisional)* · `03-clean-architecture.md` *(provisional)*
  - `04-riverpod-state-management.md` *(provisional)* · `05-gorouter-navigation.md` *(provisional)* · `06-database-and-migrations.md` *(provisional)*
  - `07-offline-first.md` · `08-security-and-privacy.md` · `09-ui-ux-and-accessibility.md`
  - `10-testing-and-qa.md` · `11-documentation-and-obsidian.md` · `12-git-and-github-safety.md`
  - `13-dependency-management.md` · `14-import-file-handling.md` · `15-localization-and-i18n.md` *(provisional)*
- **Reusable Workflows (`.antigravity/workflows/`, registered as skills in `.agents/skills.json`):**
  - `feature-planning` · `feature-implementation` · `code-review` · `testing-and-verification`
  - `bug-investigation` · `documentation-update` · `milestone-completion`

*(This project lives inside the enclosing Obsidian vault. Do not create a nested `.obsidian/` vault or alter enclosing vault settings.)*
