---
title: Network Independence
project: ASCEND
status: Accepted
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - architecture
  - step-4
---

# Network Independence

## Purpose

Documents ASCEND's strict architectural boundary enforcing zero mandatory network connectivity, zero hidden data egress, and honest separation between local features and impossible offline claims.

## Architectural Guarantees

1. **Zero remote backend:** No REST/GraphQL client, BaaS SDK, WebSocket, or remote configuration endpoint is part of ASCEND's baseline architecture.
2. **Zero remote AI:** Smart Import, recommendations, and scoring run 100% on-device. No user plan, screenshot, meal, or journal entry is sent to any external LLM or OCR API.
3. **Zero ads / telemetry SDKs:** No advertising IDs, analytics trackers, crash-upload SDKs, or remote font loaders (`google_fonts` runtime fetching is **prohibited** — bundle licensed font files locally in `assets/fonts/`!).
4. **No global live leaderboards:** Because disconnected devices cannot synchronize without a backend, ASCEND provides **Local League** (profiles on the same device, or personal self-benchmarks) and labels it unmistakably as **Local**.
5. **User-initiated egress only:** Data leaves the device solely when the user explicitly saves/shares a PDF, CSV, or encrypted backup via OS pickers or share sheet.

## Build-Time & Runtime Verification Plan (Step 5+)

- **Android `INTERNET` permission check:** Inspect the merged release `AndroidManifest.xml`. Strongly prefer omitting `android.permission.INTERNET` in production Android builds (candidate in `ADR-009` / `OTD-006`). If any approved plugin merges it transitively, document why and verify zero outbound traffic. *(Note: debug Flutter builds add `INTERNET` for DevTools/hot reload — always audit the **release** manifest!)*
- **iOS privacy manifest & network audit:** Verify `PrivacyInfo.xcprivacy`, confirm `NSAppTransportSecurity` has no relaxed HTTP exceptions, and inspect runtime traffic with a local capture proxy during offline/online QA runs.
- **ML Kit caveat:** Before shipping `google_mlkit_text_recognition`, verify whether the native Google ML Kit library attempts any Play Services/diagnostics communication, and choose the **bundled** model variant (never dynamic runtime download) if adopted.

## Related Documents

- [[OFFLINE_FIRST_ARCHITECTURE]]
- [[PRIVACY_BY_DESIGN]]
- [[PERMISSIONS]]
- [[SECURITY_TESTING]]
