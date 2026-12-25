---
title: Rule — Security and Privacy
status: Active
created: 2026-12-25
updated: 2026-12-25
---

# 08 — Security and Privacy

- Apply privacy by design and data minimization in every feature.
- Never hardcode keys, secrets, salts, IVs, passphrases, or tokens in code, assets, or Git.
- Never invent custom cryptography — use maintained standard algorithms (`Android Keystore` / `Apple Keychain` for key wrapping; AEAD + memory-hard KDF for backups once approved).
- Never log passwords, PINs, keys, passphrases, journal text, meal entries, body metrics, or raw imported documents.
- Request only least-privilege OS permissions at the exact moment a user triggers a feature needing them.
- Keep private reflections and sensitive health entries out of Local League views, lock-screen notifications, home-screen widgets, and default exported summaries.
- Clean up temporary export/import/staging files promptly and exclude mismatched encrypted DBs from unintended unencrypted OS backups.
- Never claim security guarantees (e.g., "encrypted", "isolated", "leak-free") without verified evidence from actual inspection and tests.
