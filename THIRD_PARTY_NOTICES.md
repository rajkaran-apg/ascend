# Third-Party Notices — ASCEND

> **Notice Status:** Inventory prepared from `app/mobile/pubspec.yaml` and `app/mobile/pubspec.lock` on `2026-12-25` (Step 13.5).  
> **Verification Caveat:** Upstream `LICENSE` texts inside the local Pub cache were **not directly accessible** inside the stabilization sandbox. Before any public release, regenerate and verify exact upstream license texts (e.g., via `flutter pub` / pub.dev and Flutter's `LicenseRegistry`) and complete a qualified legal review. **This file is not a legal compliance certification.**

## Direct Runtime Dependencies (`app/mobile/pubspec.yaml`)

| Package | Resolved Version (`pubspec.lock`) | Expected License (Verify Upstream) | Purpose |
| :--- | :--- | :--- | :--- |
| `flutter` | SDK (`3.50.4` per project docs) | BSD-3-Clause | Cross-platform UI framework |
| `material_ui` | `1.14.0` | BSD-3-Clause *(verify upstream)* | Material UI components |
| `cupertino_icons` | `1.0.9` | MIT | iOS-style icon font |
| `flutter_riverpod` | `3.5.0` | MIT | State management (`riverpod 3.5.0`) |
| `go_router` | `18.2.1` | BSD-3-Clause | Declarative routing |
| `drift` | `2.36.0` | MIT | Type-safe SQLite ORM |
| `sqlite3` | `3.9.4` | MIT *(bundles native SQLite / `sqlite3mc` — see below)* | SQLite bindings via Dart build hooks |
| `flutter_secure_storage` | `10.3.4` | BSD-3-Clause | Android Keystore / Apple Keychain wrapper |
| `path_provider` | `2.1.7` | BSD-3-Clause | Platform app-private directory paths |
| `path` | `1.9.1` | BSD-3-Clause | Cross-platform path utilities |
| `uuid` | `4.7.0` | MIT | UUID generation for local profile/record IDs |
| `cryptography` | `2.9.0` | Apache-2.0 | `Argon2id` PIN hashing (and planned `.ascendbak` AEAD) |
| `local_auth` | `3.0.4` | BSD-3-Clause | Native OS biometric prompt (`BiometricPrompt` / Face ID / Touch ID) |

## Direct Development Dependencies (`app/mobile/pubspec.yaml`)

| Package | Resolved Version (`pubspec.lock`) | Expected License (Verify Upstream) | Purpose |
| :--- | :--- | :--- | :--- |
| `flutter_test` | SDK | BSD-3-Clause | Unit & widget testing |
| `flutter_lints` | `6.0.0` | BSD-3-Clause | Recommended Flutter lint rules |
| `drift_dev` | `2.36.0` | MIT | Drift code generator |
| `build_runner` | `2.17.2` | BSD-3-Clause | Dart build-time code generation |

## Key Native & Platform Sub-Packages (`pubspec.lock`)

| Component | Resolved Version | Notes |
| :--- | :--- | :--- |
| `SQLite3 Multiple Ciphers` (`sqlite3mc` hook) | `2.8.0` *(per Step 11/12 docs)* | Compiled via `hooks.user_defines.sqlite3.source: sqlite3mc`. Check exact bundled third-party cipher notices (SQLite public domain + `sqlite3mc` MIT + cipher authors such as ChaCha20/Poly1305/SQLCipher/AES implementations) inside upstream release before shipping binaries. |
| `flutter_secure_storage_darwin` | `0.3.2` | Apple Keychain implementation |
| `local_auth_android` | `2.4.0` | Android `BiometricPrompt` plugin |
| `local_auth_darwin` | `2.2.0` | iOS/macOS `LocalAuthentication` plugin |

## Notable Non-Bundled / Restricted Data & SDKs

- **IFCT 2017 (ICMR–NIN, India):** **NOT bundled.** Lacks an open redistribution license (All Rights Reserved). Do not copy or embed without explicit written permission.
- **Google ML Kit Text Recognition:** **NOT bundled.** Requires legal/privacy review of SDK terms and internal diagnostic telemetry before any future inclusion.
- **Third-Party Analytics / Ads / Cloud SDKs:** **None included.**

## Original ASCEND Assets

All 92 SVGs and 48 PNGs recorded in `assets/ASSET_MANIFEST.md` are marked as original work created for ASCEND. Confirm trademark clearance for the **ASCEND** name and brand mark before public release.

## Pre-Release Verification Checklist

- [ ] Inspect actual upstream `LICENSE` files for every direct and transitive package in `pubspec.lock`.
- [ ] Export exact `SQLite3 Multiple Ciphers` (`sqlite3mc`) third-party attribution text for the pinned commit/release.
- [ ] Wire Flutter's built-in `showLicensePage` (or equivalent offline notices screen) once Settings UI is implemented.
- [ ] Complete qualified legal review (`legal/`).
