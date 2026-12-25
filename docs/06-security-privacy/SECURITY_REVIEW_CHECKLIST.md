---
title: Security Review Checklist
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
---

# Security Review Checklist

## Purpose

Provides a reusable gate checklist to run before major milestones and public releases. Items remain unchecked until verified against real implementation artifacts.

## 1. Encryption & Key Management
- [ ] Local database encryption uses an actively maintained, vetted solution (no custom crypto).
- [ ] Encryption keys are generated via CSPRNG and protected via Android Keystore / Apple Keychain.
- [ ] Zero hardcoded secrets, keys, salts, or passphrases in source, assets, or Git history.
- [ ] Encrypted backups use AEAD + strong KDF and verify integrity before committing restore.
- [ ] Optional profile PINs use salted, memory-hard hashing with brute-force throttling.

## 2. Privacy & Network Isolation
- [ ] Zero ads, behavioral analytics, or unapproved telemetry SDKs bundled.
- [ ] Merged Android manifest & iOS `Info.plist` / privacy manifest reviewed for unexpected permissions.
- [ ] Packet/runtime inspection confirms zero unexpected outbound network traffic during core offline flows.
- [ ] Smart Import processes every file locally with zero uploads.
- [ ] Sharing occurs only after explicit user action.

## 3. Data Isolation & Lifecycle
- [ ] Repository queries strictly scope reads/writes to the active profile.
- [ ] Switching profiles invalidates in-memory state and prevents cross-profile flash/leakage.
- [ ] Profile deletion removes DB rows, temp caches, drafts, scheduled notifications, and widget snapshots.
- [ ] Private reflections and notes are excluded from Local League views and default shared exports.

## 4. Storage, Files & Input Handling
- [ ] Temp Smart Import copies and export artifacts are stored in app-private cache and swept promptly.
- [ ] OS backup/transfer exclusions prevent mismatched DB/key or plaintext temp leakage.
- [ ] All DB queries are parameterized.
- [ ] Smart Import enforces file type, size, archive expansion (zip bomb), and timeout/memory guards.
- [ ] CSV exports neutralize spreadsheet formula injection where applicable.

## 5. Logging & Platform Surface
- [ ] Release logs contain zero sensitive health data, journal text, keys, passphrases, or raw imported content.
- [ ] Notification copy and home-screen widgets avoid leaking private information.
- [ ] Release builds disable debug flags, verbose logging, and test hooks.

## 6. Legal & Compliance Alignment
- [ ] Dependency license & supply-chain review completed.
- [ ] Professional legal/privacy/security review completed prior to public launch.

## Related Documents

- [[THREAT_MODEL]]
- [[SECURITY_TESTING]]
- [[QUALITY_CHECKLIST]]
- [[RELEASE_CHECKLIST]]

## Open Questions

- Should an external independent security review or penetration test be scheduled prior to broad public launch?
