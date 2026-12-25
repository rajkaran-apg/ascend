---
title: Local Security Threat Model
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - security
  - step-4
---

# Local Security Threat Model

## Purpose

Deepens the initial [[THREAT_MODEL]] into an architecture-level local security threat model covering device compromise limits, temporary files, lifecycle leaks, Smart Import attacks, backups, and dependency supply chain.

## Trust Boundaries

1. **Inside App Sandbox (Trusted once unlocked):** Verified Dart domain code, encrypted DB handle, active profile memory.
2. **OS Security Boundary:** Android Keystore / Apple Keychain, BiometricPrompt / LocalAuthentication, sandbox UID isolation.
3. **Shared-Device User Boundary:** Other household members physically holding an unlocked phone.
4. **External Untrusted Input Boundary:** User-picked `PDF`/`DOCX`/`XLSX`/`TXT`/`CSV`/`JPG`/`PNG` files, restored backup archives, OS deep links.
5. **External Output Boundary:** Home-screen widgets, lock-screen notifications, app-switcher snapshots, exported PDFs/CSVs, third-party share targets.

## Architecture Threat Evaluation

| Threat | Vector | Architecture Mitigation | Residual Risk |
| :--- | :--- | :--- | :--- |
| **Stolen locked phone / raw file dump** | Extracting `ascend.db` off flash storage | `sqlite3mc` encryption + Keystore/Keychain device-only DEK + OS backup exclusion | Device unlocked with known passcode bypasses OS boundary |
| **Shared-device snooping** | Switching profiles or viewing app switcher/widgets | Scoped `profile_id`, optional PIN (`Argon2id` + cooldown) / biometrics, privacy-masked widgets, neutral notification copy, optional `FLAG_SECURE` / iOS blur overlay | Determined owner of phone passcode can still uninstall app |
| **Malicious Smart Import file** | Zip bomb (`DOCX`/`XLSX`), corrupted PDF, huge bitmap OOM, formula injection (`=CMD...`) | File type sniff (magic bytes + ext), strict size & decompression ratio caps, background isolate timeouts, draft-only staging, CSV formula escaping on export | Unseen parser native crash inside third-party libs (mitigate via updates & fuzz fixtures) |
| **Tampered / corrupt / brute-forced backup** | Bit-flip, truncation, weak passphrase, hostile backup pointing to newer schema | `AES-256-GCM` authenticated encryption + `Argon2id` KDF + versioned header + isolated staging restore + atomic swap | Weak user passphrase remains vulnerable to offline cracking |
| **Temporary file / cache spillover** | Crashed export/import leaving plaintext files on disk | App-private cache only, immediate delete on approve/cancel/export, startup orphan sweep, OS backup exclusion | Crash window leaves transient file until next app startup |
| **Sensitive logging** | Debug prints, SQL exception parameters, GoRouter URIs | Redacted privacy-safe logger, opaque IDs in routes, `debugLogDiagnostics: false`, no remote crash SDKs | Developer mistake in debug builds (catch in code review) |
| **Profile deletion residue** | Orphaned rows, pending notifications, cached widgets, temp files | `ON DELETE CASCADE`, explicit cleanup orchestrator, widget reset, automated isolation test suite | Flash wear-leveling prevents claiming forensic byte-level erasure |
| **Supply-chain / telemetry leak** | Third-party plugin adding ads, telemetry, or `INTERNET` permission | Dependency vetting (`13-dependency-management.md`), release manifest audit, runtime packet capture QA | Native binary SDKs (e.g., ML Kit) require ongoing review |
| **Rooted / jailbroken device compromise** | Frida hooking, kernel memory dump while unlocked | Keep app minimal, never hardcode secrets, minimize secret lifetime in RAM | **Cannot guarantee protection** against active root/jailbreak malware reading unlocked memory — documented honestly! |

## Related Documents

- [[THREAT_MODEL]]
- [[ENCRYPTION_ARCHITECTURE]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[SECURITY_REVIEW_CHECKLIST]]
