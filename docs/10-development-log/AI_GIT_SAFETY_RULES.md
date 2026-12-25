---
title: AI-Assisted Git Safety Rules
project: ASCEND
status: Active
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - git
  - security
  - step-5
---

# AI-Assisted Git Safety Rules

## Purpose

Defines mandatory Git and GitHub safety rules for **Antigravity** and **Gemini** (and any AI coding assistant working on ASCEND). These rules align strictly with `AGENTS.md` and `.antigravity/rules/12-git-and-github-safety.md`.

## Mandatory Rules

1. **Inspect before editing:** Always run `git status` (and inspect branch/diff context) before modifying files.
2. **Protect uncommitted work:** Never discard, overwrite, stash-drop, or erase uncommitted user edits.
3. **No destructive commands without explicit approval:** Never run `git reset --hard`, `git clean -fd`, `git checkout -- <path>`, `git restore`, `git branch -D`, or history wipes unless the owner explicitly authorizes that exact command.
4. **Never force-push:** Never run `git push --force` or `git push --force-with-lease` without explicit owner approval.
5. **Never rewrite history:** Never run interactive rebase, `filter-repo`, or `commit --amend` on pushed commits without explicit approval.
6. **Never commit automatically:** Wait for explicit owner approval before staging and committing changes.
7. **Never push automatically:** Wait for explicit owner approval before pushing to any remote.
8. **Never alter remotes or GitHub settings:** Do not run `git remote set-url/add/remove`, change visibility, edit branch protection, modify secrets, or change permissions without explicit permission.
9. **Review staged files before every commit:** Inspect `git status` and `git diff --staged` line-by-line before proposing or executing a commit.
10. **Zero secrets or private data:** Double-check that `.env`, credentials, keystores, signing keys, tokens, real SQLite databases, `.ascendbak` files, or private exported reports are **never** staged.
11. **Explain conflicts — don't guess:** When merge/rebase conflicts occur, explain both sides and the safest resolution options instead of silently picking `--ours` or `--theirs`.
12. **One logical change per commit:** Follow [[GIT_COMMIT_CONVENTIONS]] and avoid bundling unrelated edits into a giant commit.
13. **Never create tags or releases unprompted:** Only create Git tags or GitHub Releases when explicitly instructed.

## Standard Safe Review Sequence (When Owner Requests a Commit)

1. `git status`
2. `git diff` (inspect unstaged changes)
3. Stage only the intended files (avoid blind `git add -A` when unrelated untracked files exist!)
4. `git diff --staged --stat` and full diff check (verify zero secrets / accidental ignores)
5. Propose exact Conventional Commit message
6. Commit only after explicit owner confirmation.

## Related Documents

- [[GIT_BRANCHING_STRATEGY]]
- [[GIT_COMMIT_CONVENTIONS]]
- [[REPOSITORY_BACKUP_AND_RECOVERY]]
- `AGENTS.md`
- `.antigravity/rules/12-git-and-github-safety.md`
