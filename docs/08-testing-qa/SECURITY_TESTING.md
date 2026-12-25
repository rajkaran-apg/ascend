---
title: Security Testing
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - testing
  - security
---

# Security Testing

## Purpose

Defines planned security verification activities mapped to ASCEND's [[THREAT_MODEL]] and [[SECURITY_REVIEW_CHECKLIST]]. No security tests have been run yet (documentation phase only).

## Planned Security Test Cases

| Area | Verification Method | Expected Result |
| :--- | :--- | :--- |
| **Database Encryption at Rest** | Inspect app-private DB file on test device / simulator using raw strings / standard SQLite reader without key | File cannot be opened or read as plaintext SQLite; no readable journal/meal/profile text |
| **Key Storage Verification** | Inspect preferences, app files, logs, and APK/IPA bundle | Zero hardcoded keys or plaintext keys in storage/logs/assets |
| **Network Egress Audit** | Capture traffic with network inspection proxy during onboarding, logging, Smart Import, reports, backup, and idle | Zero unexpected outbound requests |
| **Manifest / Dependency Audit** | Inspect merged `AndroidManifest.xml`, iOS `Info.plist` / `PrivacyInfo.xcprivacy`, and dependency tree | Only justified permissions; zero ad/analytics/cloud AI SDKs |
| **Profile Isolation Tests** | Automated + manual switching, reporting, league view, notifications, and profile deletion | Zero cross-profile leakage; deleted profile artifacts removed |
| **Smart Import Fuzz / Abuse** | Feed malformed PDFs, corrupted images, oversized files, DOCX/XLSX zip-bomb fixtures, formula-laden CSVs | Bounded memory/time, graceful errors, no crashes, no code/formula execution, temp files cleaned |
| **Backup Tamper & Recovery** | Modify byte in backup archive, test wrong passphrase, interrupt restore | Fails cleanly without altering existing live database |
| **Widget & Notification Privacy** | Lock screen + home screen inspection with locked profile | No private journal text, body weights, or sensitive notes exposed |
| **CSV Formula Injection** | Export meal/note values starting with `=`, `+`, `-`, `@` and open in spreadsheet reader | Safely neutralized/escaped |
| **PIN Lock Throttling (if added)** | Repeated incorrect PIN attempts | Rate-limiting / cooldown triggers; no plaintext PIN stored |

## Related Documents

- [[THREAT_MODEL]]
- [[SECURITY_REVIEW_CHECKLIST]]
- [[DATA_ENCRYPTION]]
- [[OFFLINE_TESTING]]

## Open Questions

- Will independent third-party penetration testing be budgeted prior to public v1.0 launch?
