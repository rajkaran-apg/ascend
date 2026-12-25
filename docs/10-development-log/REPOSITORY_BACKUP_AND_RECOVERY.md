---
title: Repository Backup and Recovery
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - git
  - security
  - step-5
---

# Repository Backup and Recovery

## Purpose

Defines backup and recovery practices for ASCEND's **source code, documentation, and design assets** — clearly separated from **application end-user data backups**.

> **Golden Rule:** **Never commit real user databases, private health logs, unencrypted backups, or signing keystores to Git or GitHub** (even in a private repository!).

## 1. Source-Code vs. User-Data Backup

| Category | What It Holds | Proper Backup Strategy | Put in GitHub? |
| :--- | :--- | :--- | :--- |
| **Source Code & Docs** | `app/`, `docs/`, `obsidian/`, `.github/`, `.agents/`, `.antigravity/`, templates | Git + GitHub remote **PLUS** periodic local/external encrypted copy | **Yes** |
| **Large Design / Source Assets** | Raw character artwork (`.psd`/`.kra`), unoptimized media, fonts | Git (when reasonable) or dedicated encrypted external/cloud archive *(re-evaluate Git LFS later if repo grows large)* | Only vetted, licensed, reasonably sized files |
| **Signing Keys & Secrets** | Android upload keystore, `key.properties`, iOS certs/provisioning | Offline encrypted password manager / encrypted USB backup (2 separate physical locations) | **NEVER** |
| **Application User Data** | Real user `ascend.db`, reflections, meal/workout logs, `.ascendbak` | User-initiated encrypted `.ascendbak` backups (`SECURE_BACKUP_ARCHITECTURE.md`) stored where the user chooses | **NEVER** |

## 2. Why GitHub Alone Is Not Enough

GitHub is an essential remote copy, but account lockouts, accidental deletions, compromised tokens, or force-pushes can still cause loss. Maintain at least **one additional independent backup** of:
- The repository (periodic `git bundle create ascend-YYYY-MM-DD.bundle --all` stored offline/external drive).
- Any **uncommitted** local docs/design files (note: `git bundle` only backs up committed history!).
- The enclosing Obsidian vault notes and attachments.

## 3. Recovery Playbooks

### A. Accidental File Deletion (Before Commit)
- Check `git status`. Restore a tracked file carefully with owner approval (`git restore <path>`).
- If untracked: check OS Recycle Bin, editor local history, Obsidian file recovery, or external backup.

### B. Accidental Bad Commit
- **Not pushed yet:** Review `git log`, revert cleanly or adjust only with owner approval.
- **Already pushed to `main`:** Prefer **`git revert <commit-sha>`** (creates a safe forward undo commit without rewriting shared history!).

### C. Corrupted Local Repository (`.git` damage)
1. **Back up the current working folder first** (preserves uncommitted edits!).
2. Clone a fresh copy from `origin` (or restore from latest `git bundle`).
3. Copy back verified uncommitted changes carefully, inspect `git status` & `git diff`.

### D. Credential / Secret Exposure
1. **Immediately rotate/revoke** the exposed key, token, or password — deleting the file in a new commit does **not** remove it from Git history!
2. Notify/assess impact (check GitHub Secret Scanning / audit logs if available).
3. Plan history scrubbing only carefully with explicit owner approval (and invalidate leaked signing credentials/keys permanently).

## Related Documents

- [[AI_GIT_SAFETY_RULES]]
- [[GITHUB_REPOSITORY_PROTECTION]]
- [[SECURE_BACKUP_ARCHITECTURE]]
- [[BACKUP_AND_RESTORE]]
