# Security Policy

## Project Security Posture

ASCEND is designed as an **offline-first, local-storage** mobile application. Protecting user privacy, profile isolation, local database encryption, and safe untrusted-file handling (Smart Import) are core priorities.

> **Current Stage:** Pre-implementation (Step 5). No production application binary or release exists yet.

## Reporting a Security Vulnerability

**Do NOT open a public GitHub issue for security vulnerabilities.**

> **[ACTION REQUIRED — PROJECT OWNER]:** Replace this placeholder with your verified private reporting channel before public release (for example, GitHub Private Vulnerability Reporting once enabled, or a dedicated security contact email). **No security email or private reporting channel is configured yet.**

## What to Include in a Report

- Clear description of the vulnerability and potential impact (e.g., profile isolation bypass, key leakage, malformed Smart Import crash/exploit, backup integrity bypass).
- Affected component, branch/commit, or app version.
- Steps to reproduce or minimal sanitized proof-of-concept.
- Device model, Android/iOS OS version, and offline/online state.
- Suggested remediation (optional).

## What Must NEVER Be Disclosed Publicly

- Real user health, nutrition, hydration, workout, sleep, or daily reflection records.
- Real encryption keys, Keystore/Keychain dumps, PINs, passphrases, or backup archives (`.ascendbak`).
- Signing keystores, provisioning profiles, tokens, or credentials.
- Unpatched exploit details before a fix and coordinated disclosure window are agreed.

## Responsible Disclosure & Handling Process

1. Maintainer acknowledges receipt once a private channel is configured.
2. Issue is reproduced safely using **synthetic test data only**.
3. Impact, severity, and fix plan are assessed privately.
4. Fix, regression tests, and security notes are prepared and released.
5. Reporter credit is offered if desired after remediation.

*Note: No guaranteed response SLA is claimed until a formal maintainer security process is established.*
