---
title: Rule — Git and GitHub Safety
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 12 — Git and GitHub Safety

- Inspect `git status` before making any changes.
- Never discard, reset, or overwrite uncommitted user work.
- Never run destructive Git commands (`reset --hard`, `clean -fd`, `checkout -- .`, branch deletes) without explicit owner approval.
- Never force-push or rewrite Git history without explicit owner approval.
- Never commit or push without explicit owner approval.
- Never modify Git remotes, repository visibility, branch protection, or GitHub settings without explicit permission.
- Never commit secrets, keystores, signing credentials, local databases, personal backups, or sensitive test fixtures.
- Inspect the complete diff (`git status` and `git diff`) before proposing any commit.
