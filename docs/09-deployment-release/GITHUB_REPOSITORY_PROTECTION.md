---
title: GitHub Repository Protection Plan
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - github
  - security
  - step-5
---

# GitHub Repository Protection Plan

## Purpose

Documents recommended GitHub repository security and branch-protection settings for `rajkaran-apg/ascend`.

> **Verification Honesty:** **No GitHub settings were modified or inspected remotely during Step 5** (offline sandbox / read-only policy). None of the settings below should be assumed enabled until verified directly inside GitHub → *Settings*.

## Protection Categories

### 1. Settings That Can Be Enabled Now (Manual Owner Action)
| Setting | Location | Benefit |
| :--- | :--- | :--- |
| **Protect `main` (Ruleset / Branch Protection)** | *Settings → Rules / Branches* | Block **force pushes** and **accidental deletion** of `main` |
| **Require Pull Request before merging to `main`** | Branch Ruleset on `main` | Prevents accidental direct pushes; keeps history reviewable even for solo dev (allow owner bypass only if explicitly desired for emergencies) |
| **Automatically delete head branches** | *Settings → General → Pull Requests* | Keeps branch list clean after merges |
| **Restrict merge types** | *Settings → General → Pull Requests* | Prefer **Squash merging** for clean linear history |
| **Enable Dependabot security updates & alerts** *(if supported)* | *Settings → Code security* | Early warnings on vulnerable packages once `pubspec.yaml` / Actions exist |
| **Enable Private Vulnerability Reporting** *(if public repo)* | *Settings → Code security* | Gives `SECURITY.md` a real private reporting inbox |
| **Two-Factor Authentication (2FA)** on GitHub account | Account Security | Protects repo, tags, and releases from account takeover |

### 2. Settings to Enable *After* Automated CI Exists (Step 6+)
| Setting | Why Wait? |
| :--- | :--- |
| **Require status checks to pass before merging** | Do not require checks until real CI workflows exist (otherwise PRs get permanently blocked!) |
| **Require branches to be up to date before merging** | Useful once CI tests validate integration against `main` |
| **Require approving review (≥ 1)** | Helpful once a second human contributor joins (for solo dev, self-approval isn't possible on GitHub!) |
| **Require signed commits (optional)** | Good supply-chain hygiene once GPG/SSH signing keys are configured locally |

### 3. Plan / Visibility / Permission Considerations
- **Private vs. Public repositories:** Certain GitHub features (branch protection rulesets, Secret Scanning, Push Protection, CodeQL, Dependabot alerts, Private Vulnerability Reporting) vary by **GitHub Free vs. Pro/Team** and whether the repository is **public or private**. Verify availability in GitHub's *Settings → Code security* tab rather than assuming all features are included.
- **Avoid leaking private health plans or secrets** regardless of repo visibility — private repositories can still be exposed via leaked tokens, collaborators, or accidental public switching.

## Related Documents

- [[GIT_BRANCHING_STRATEGY]]
- [[CI_CD_STRATEGY]]
- [[AI_GIT_SAFETY_RULES]]
- [[REPOSITORY_BACKUP_AND_RECOVERY]]
- `SECURITY.md`
