---
title: Privacy Policy Requirements
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - legal
---

# Privacy Policy Requirements

> [!warning] Planning Document — Not Legal Advice
> This document lists **requirements for drafting** ASCEND's future Privacy Policy. It is **not** the final Privacy Policy, legal advice, or a declaration of compliance. **Qualified legal review is required.**

## Purpose

Ensures the future published Privacy Policy accurately matches ASCEND's offline-first architecture, OS permissions, third-party dependencies, and store disclosure requirements.

## Required Sections (To Be Drafted & Counsel-Reviewed)

1. **Developer Identity & Contact:** Legal name/entity, contact email for privacy inquiries, and grievance contact if required (e.g., India DPDP).
2. **Offline-First / On-Device Data Statement:** Plain explanation that personal fitness, nutrition, hydration, workout, sleep, and reflection data remain stored locally on the device by default.
3. **No Mandatory Account / No Ads / No Tracking:** Accurate statement reflecting verified production build (never claim zero SDKs without auditing dependencies first!).
4. **Local Encryption & Security Summary:** Honest summary of encryption-at-rest and Keystore/Keychain protection, plus residual risks (e.g., unlocked device access, lost backup passphrase).
5. **Smart Import Processing:** Explicit confirmation that imported files are parsed locally on-device and not uploaded to cloud AI services.
6. **Optional Exports, Backups & Sharing:** Clarify that once a user exports a PDF/CSV/backup or shares via another app, the receiving app/storage provider governs that copy's privacy.
7. **Permissions Explained:** Notifications, file/photo picker, optional biometrics — why each is requested and that core use works without optional permissions.
8. **Data Retention & Deletion:** Explain how editing/deleting records and profiles works locally and note OS/backup retention nuances.
9. **Children's Privacy:** Accurate policy aligned with finalized launch age floor and regional requirements.
10. **Policy Updates:** How users are notified of changes (e.g., in-app notice and updated effective date).

## Consistency Verification Before Publish

- Privacy Policy **must match**:
  - Actual Android merged manifest & iOS `Info.plist` / Privacy Manifest (`PrivacyInfo.xcprivacy`).
  - Google Play Data Safety form.
  - Apple App Store App Privacy nutrition label.
  - Actual bundled SDKs and open-source packages.

## Related Documents

- [[LEGAL_REQUIREMENTS]]
- [[INDIA_DPDP_CONSIDERATIONS]]
- [[PRIVACY_BY_DESIGN]]
- [[PERMISSIONS]]

## Open Questions

- Where will the public Privacy Policy URL be hosted (required by both Play Store and App Store, even for offline apps)?
- Will an in-app offline copy of the Privacy Policy also be bundled inside `Settings`?
