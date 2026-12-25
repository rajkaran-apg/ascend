---
title: Error Handling Architecture
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Error Handling Architecture

## Purpose

Defines a consistent, privacy-safe error-handling model across ASCEND so failures never crash the app silently, leak sensitive data, or leave local databases in inconsistent states.

## Typed Failure Hierarchy (`core/errors/`)

Map low-level exceptions (`SqliteException`, `FileSystemException`, `PlatformException`, parser exceptions) inside `data/` and `core/` into sealed domain `AppFailure` categories — UI never parses raw stack traces or SQL error strings.

| Failure Category | Examples | User Recovery Action |
| :--- | :--- | :--- |
| **`ValidationFailure`** | Empty required field, invalid unit, unsafe/extreme negative input | Inline form feedback; keep user input intact |
| **`ProfileAccessFailure`** | Locked profile, invalid PIN, cancelled biometrics, deleted active profile | Return to unlock/profile switcher cleanly |
| **`StorageFailure`** | DB open failure, Keystore key unavailable, disk full, failed migration | Calm error screen with retry / restore-from-backup guidance; **never auto-wipe DB** |
| **`ImportFailure`** | Unsupported format, oversized file, zip-bomb threshold hit, unreadable/corrupt PDF, low-confidence OCR | Clear reason + cancel/retry; zero partial commits; clean temp copy |
| **`BackupFailure`** | Wrong passphrase, corrupted/tampered archive (AEAD tag fail), incompatible newer schema | Keep live data untouched; explain clearly |
| **`ExportFailure`** | Insufficient space, font/PDF render error, user cancelled save/share | Report clean cancel (not error) or show storage recovery hint |
| **`PermissionFailure`** | Notifications/photos/biometrics denied or permanently denied | Graceful degraded state + optional OS Settings link |
| **`UnexpectedFailure`** | Uncaught runtime errors | Safe fallback UI + redacted local diagnostic record |

## Error Handling Rules

1. **Fail closed on security & persistence:** If encryption key retrieval or migration fails, **halt access and surface safe recovery options** — never open an unencrypted fallback DB or silently recreate an empty database overwriting user data.
2. **Transactions prevent partial writes:** Multi-row commits roll back cleanly on failure.
3. **Cancellation is not a crash:** Cancelling a file picker, biometric prompt, or share sheet is modeled as a normal `Cancelled` outcome, not an alarming red error.
4. **Plain-language UX:** Error messages are readable for ages ~12–65 and always offer a clear next step.
5. **Privacy-safe logging:** Local logs record error category, non-sensitive error code, and sanitized stack trace — **never** SQL parameter values, meal/workout contents, journal entries, keys, passphrases, PINs, or full file names containing personal info.
6. **Top-level safety nets (Step 5 bootstrap):** Wire Flutter framework error hooks (`FlutterError.onError`, `PlatformDispatcher.instance.onError`) strictly to local privacy-safe logging (zero remote crash-reporting SDKs by default).

## Related Documents

- [[APPLICATION_ARCHITECTURE]]
- [[DATABASE_MIGRATION_STRATEGY]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[SMART_IMPORT_ARCHITECTURE]]
