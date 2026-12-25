---
title: Threat Model
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
---

# Threat Model

## Purpose

Identifies key assets, likely adversaries, realistic threats, and planned mitigations for ASCEND as an offline-first mobile application. This is a living planning document to be revisited before major releases.

## Key Assets

- User health, nutrition, hydration, workout, and sleep logs
- Private daily reflections and notes
- Multiple profile boundaries on shared devices
- Encryption keys & backup passphrases
- Smart Import source documents and extracted drafts
- Exported PDF/CSV reports and encrypted backup archives
- Integrity of scoring, streaks, and historical calculations

## Threat Matrix (Initial Analysis)

| ID | Threat | Likelihood / Impact | Planned Mitigation | Status |
| :--- | :--- | :--- | :--- | :--- |
| `T-01` | **Unauthorized access on a shared device** (e.g., family member opening another profile) | Medium / High | Logical profile isolation, optional PIN/biometric lock, clear state on switch, privacy-masked widgets & notifications | Proposed |
| `T-02` | **Device theft / offline file extraction** | Low–Med / High | Encrypted local database + Keystore/Keychain-wrapped keys; no plaintext temp spillover | Proposed |
| `T-03` | **Malicious or malformed Smart Import file** (oversized image, DOCX/XLSX zip bomb, malformed PDF, CSV injection) | Medium / Medium–High | Strict file-size/expansion limits, untrusted-input parsing in isolated worker, output sanitization on CSV export, mandatory draft review | Proposed |
| `T-04` | **Unintended data leakage via third-party dependency** (hidden analytics/network call) | Medium / High | Minimal dependencies, license/privacy audit before adding packages, inspect merged manifests & network calls in QA | Proposed |
| `T-05` | **Backup tampering, corruption, or weak passphrase** | Medium / High | Authenticated encryption (AEAD), strong KDF, passphrase strength guidance, staged restore verification before live swap | Proposed |
| `T-06` | **Lock-screen / notification / app-switcher leakage** | Medium / Medium | Neutral notification copy, widget data minimization, optional app-switcher blur | Proposed |
| `T-07` | **SQL injection or parser crash via user/imported text** | Low / Medium–High | Parameterized queries (Drift), input validation, defensive error handling | Proposed |
| `T-08` | **Data loss from crash, bad migration, or accidental delete** | Medium / High | Atomic transactions, tested migrations, explicit delete confirmation, user-initiated encrypted backups | Proposed |
| `T-09` | **Harmful self-improvement incentives** (health safety threat) | Medium / High | Safe caps on hydration/workout/league scoring, rest days never penalized, disclaimers, professional review | Confirmed direction |

## Out-of-Scope / Residual Risks

- A fully rooted/jailbroken device with active malware or a compromised OS can inspect in-memory decrypted data while the app is unlocked — standard mobile OS limit (communicate honestly).
- User-chosen weak backup passphrases or sharing exported plaintext PDFs/CSVs externally shifts protection responsibility to the user.

## Related Documents

- [[PRIVACY_BY_DESIGN]]
- [[DATA_ENCRYPTION]]
- [[LOCAL_STORAGE_SECURITY]]
- [[SECURITY_REVIEW_CHECKLIST]]
- [[SECURITY_TESTING]]

## Open Questions

- Should rooted/jailbroken device warnings be considered, or avoided to prevent false positives on developer/custom-ROM devices?
- Should PIN entry implement escalating temporary cooldowns against brute-force guessing on shared devices?
