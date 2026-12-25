---
title: Local Storage Security
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
---

# Local Storage Security

## Purpose

Defines file-system hygiene rules for everything ASCEND stores outside the encrypted database (temp files, Smart Import staging, PDF/CSV exports, widget snapshots, preferences, and OS backups).

## Storage Zones

| Zone | Allowed Contents | Required Protection |
| :--- | :--- | :--- |
| **App-Private Database Dir** | Encrypted SQLite database(s) | SQLite encryption + OS sandbox permissions |
| **OS Secure Storage** | DB key material, optional PIN hash metadata | Android Keystore / Apple Keychain |
| **App-Private Cache / Temp** | Active Smart Import copies, in-progress PDF/CSV generation, staged backup restore | Minimize lifetime; delete immediately on success, cancel, or app startup sweep |
| **App-Private Assets / Preferences** | Non-sensitive UI preferences (theme, onboarding seen, language) | Avoid storing health logs, notes, or secrets in plain `SharedPreferences` / `UserDefaults` |
| **Widget Shared Container** | Minimal, non-sensitive display snapshot | Never store reflections, exact body weights, or keys; honor lock/privacy mask |
| **User-Chosen External Storage** | Explicitly exported PDF/CSV or encrypted backup archives | User controls destination; backups must stay encrypted |

## OS Backup & Transfer Hygiene (To Verify During Implementation)

- Audit **Android Auto Backup** / device transfer rules (`dataExtractionRules` / `backup_rules`) so encrypted DB files aren't copied without their non-exportable Keystore keys (which causes broken restores) and temp caches aren't backed up in plaintext.
- Audit **iOS iCloud Backup** exclusion attributes (`isExcludedFromBackup`) for temp caches, Smart Import copies, and DB/key mismatches.

## Cleanup Guarantees & Honest Limits

- Startup sweep removes orphaned temp files left by crashes or interrupted exports.
- Profile deletion clears database rows, profile-specific temp files, cached reports, scheduled notifications, and widget snapshots.
- Do **not** promise forensic-grade cryptographic wiping of individual deleted rows on flash storage; explain deletion clearly and rely on full-database/device encryption.

## Related Documents

- [[LOCAL_DATA_SECURITY]]
- [[DATA_ENCRYPTION]]
- [[BACKUP_AND_RESTORE]]
- [[HOME_SCREEN_WIDGETS]]
- [[SMART_IMPORT]]

## Open Questions

- Should ASCEND exclude the main encrypted database from Android Auto Backup and iCloud Backup completely, relying solely on user-initiated encrypted backups? *(Recommended for predictability — confirm in ADR.)*
- Should exported PDF/CSV files generated for the native share sheet be removed automatically after share intent completes (handling OS async reading safely)?
