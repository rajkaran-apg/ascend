---
title: Security and Privacy Context
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# Security and Privacy Context

## Core Security & Privacy Posture

- **Privacy by design:** Data remains on-device by default; zero mandatory cloud, AI uploads, ads, or analytics SDKs.
- **Profile isolation:** Logical separation across local profiles (`OTD-002` evaluates single encrypted DB vs. per-profile encrypted DBs); clean deletion of DB rows, caches, notifications, and widget snapshots.
- **Encryption & keys:** Encryption at rest planned via maintained SQLite encryption (`OTD-001`) with keys protected by `Android Keystore` / `Apple Keychain`; backups encrypted with user passphrase (AEAD + memory-hard KDF, `OTD-003`).
- **Untrusted imports:** Validate file type/size/archive expansion, parse in isolated workers, require draft approval, sanitize CSV exports, delete temp files.
- **Minimal surface:** Least-privilege permissions, neutral lock-screen notifications, minimal non-sensitive widget snapshots, no sensitive values in logs, OS backup exclusion audit (`OTD-006`).
- **Legal planning status:** All legal docs in `docs/07-legal-compliance/` (India DPDP, child safety 12–17, privacy policy, terms, health disclaimers, IP) are **planning checklists requiring qualified professional legal review**, not declarations of compliance.

## Authoritative Docs

- `docs/06-security-privacy/PRIVACY_BY_DESIGN.md`
- `docs/06-security-privacy/DATA_ENCRYPTION.md`
- `docs/06-security-privacy/LOCAL_STORAGE_SECURITY.md`
- `docs/06-security-privacy/PERMISSIONS.md`
- `docs/06-security-privacy/THREAT_MODEL.md`
- `docs/06-security-privacy/SECURITY_REVIEW_CHECKLIST.md`
- `docs/03-database/PROFILE_DATA_ISOLATION.md`
- `docs/07-legal-compliance/LEGAL_REQUIREMENTS.md`
