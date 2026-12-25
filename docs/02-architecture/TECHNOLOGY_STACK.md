---
title: Technology Stack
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

# Technology Stack & Decision Matrix

## Purpose

Evaluates every proposed technology for ASCEND using current official documentation and `pub.dev` verification performed on `2026-12-25`. Decisions that still require prototype compilation, device benchmarking, or owner approval are explicitly marked **Proposed** (see [[ADR_INDEX]]).

> **Verification Note:** Package versions and licenses reflect `pub.dev` and official upstream documentation retrieved on `2026-12-25`, plus resolved Step 6 foundation versions from `app/mobile/pubspec.lock`. Only `flutter_riverpod`, `go_router`, `material_ui`, `cupertino_icons`, and `flutter_lints` are currently installed in `app/mobile/`; all other planned packages remain uninstalled until approved milestones.

## Technology Decision Matrix

| Area | Candidate | Verified License | Latest Observed | Android / iOS | Offline? | Maintenance & Key Alternatives | Status / ADR |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Framework & Language** | Flutter + Dart | BSD-3-Clause | **Installed:** Flutter `3.50.4` / Dart `3.14.4` | Yes / Yes | Yes | Actively maintained by Google; alt: React Native, Kotlin Multiplatform (higher UI parity cost or dual native UI) | **Accepted & Configured** (`ADR-001`) |
| **State Management** | `flutter_riverpod` | MIT | **Installed:** `^3.5.0` (`3.5.0` locked) | Yes / Yes | Yes | Actively maintained; alt: `flutter_bloc` (more boilerplate), `provider` (older, less compile-safe DI) | **Configured** (`ADR-002`) |
| **Navigation** | `go_router` | BSD-3-Clause | **Installed:** `^18.2.1` (`18.2.1` locked) | Yes / Yes | Yes | Official Flutter team package; alt: `auto_route` (codegen heavy), Navigator 2.0 direct | **Configured** (`ADR-003`) |
| **Architecture** | Clean Architecture + Feature-First | N/A | N/A | Yes / Yes | Yes | Matches Step 1 `app/mobile/lib/` skeleton; alt: MVC/MVVM flat (weaker isolation & testability) | **Accepted** (`ADR-004`) |
| **Local Database** | `drift` + SQLite | MIT | `2.32.0+` / `2.35.x` | Yes / Yes | Yes | Type-safe SQL, reactive streams, migrations; alt: `sqflite` (less type safety), Isar/ObjectBox (less relational SQL control) | **Proposed** (`ADR-005`) |
| **Database Encryption** | `SQLite3MultipleCiphers` (`sqlite3mc`) via Drift/`sqlite3` Dart build hooks | MIT (+ bundled third-party notices) | Integrated via `drift >= 2.32` & `sqlite3 >= 3.x` | Yes / Yes | Yes | Replaces legacy `sqlcipher_flutter_libs` / `sqlite3_flutter_libs` collisions; alt: `encrypted_drift` + `sqflite_sqlcipher` (older sqflite path, ProGuard/setup friction), commercial SQLCipher | **Proposed** (`ADR-006`) — *spike required* |
| **Secure Key Storage** | `flutter_secure_storage` | BSD-3-Clause | `11.x+` | Yes / Yes | Yes | Wraps Android Keystore & Apple Keychain; alt: custom MethodChannel (more maintenance risk) | **Proposed** (`ADR-007`) — *verify migration/Keystore edge cases* |
| **Backup Cryptography** | `cryptography` (+ optional `cryptography_flutter`) | Apache-2.0 | Actively maintained | Yes / Yes | Yes | Standard `AesGcm` + RFC 9106 `Argon2id` using platform crypto via `cryptography_flutter` with Dart fallback; alt: `pointycastle` (lower-level API) | **Proposed** (`ADR-015`) — *benchmark Argon2id* |
| **Local Notifications** | `flutter_local_notifications` | Permissive BSD-style | `18.x+` | Yes / Yes | Yes | Widely adopted; alt: `awesome_notifications` (heavier/different licensing history), native plugin | **Proposed** (`ADR-011`) — *verify exact-alarm rules* |
| **Charts** | `fl_chart` | MIT | `1.3.2+` | Yes / Yes | Yes | Flexible Flutter-native charts; alt: `syncfusion_flutter_charts` (proprietary EULA / Community revenue cap), `graphic` | **Proposed** — *verify a11y table fallback* |
| **Animations** | Built-in Flutter animations (+ optional `rive`) | Flutter BSD-3 / `rive` MIT runtime | `rive 0.14.11+` | Yes / Yes | Yes | Prefer built-in animations for UI transitions; add `rive` only if character motion justifies bundle/tooling terms (note Rive editor/cloud pricing terms vs. MIT runtime) | **Proposed** (optional `rive`) |
| **PDF Generation** | `pdf` | Apache-2.0 | `3.14.0+` | Yes / Yes | Yes | Pure Dart offline PDF rendering; verify bundled Unicode fonts (e.g., Devanagari if localized); alt: `syncfusion_flutter_pdf` (proprietary EULA) | **Proposed** (`ADR-012`) |
| **Native Printing / Preview** | `printing` | Apache-2.0 | `5.15.1+` | Yes / Yes | Yes | Companion to `pdf` for preview/print/share PDF; alt: external PDF viewer intent | **Proposed** (`ADR-012`) |
| **CSV Generation / Parsing** | `csv` | MIT | Actively maintained | Yes / Yes | Yes | Lightweight pure Dart RFC 4180 CSV helper; sanitize spreadsheet formula prefixes on export | **Proposed** (`ADR-012`) |
| **Native Sharing** | `share_plus` | BSD-3-Clause | `13.3.1+` | Yes / Yes | Yes | OS share sheet only on explicit user action; alt: `printing` share (PDF only) | **Proposed** (`ADR-012`) |
| **File Selection** | `file_picker` | MIT | `13.6.0+` | Yes / Yes | Yes | Uses scoped OS pickers (`SAF` / iOS Document Picker) avoiding broad storage permissions; alt: `file_selector` (official Flutter package, fewer formats/options) | **Proposed** (`ADR-010`) |
| **Spreadsheet Parsing (`.xlsx`)** | `excel` + `archive` | MIT / Apache-2.0 | Actively maintained | Yes / Yes | Yes | Pure Dart; verify memory limits & zip-bomb guards on untrusted files | **Proposed** (`ADR-010`) |
| **PDF Text Reading** | `pdfrx` (PDFium) or text-extraction evaluation | MIT | Actively maintained | Yes / Yes | Yes | Open-source PDFium-based alternative avoiding proprietary `syncfusion_flutter_pdf`; validate text extraction vs. rendering binary size | **Proposed** (`ADR-010`) — *spike required* |
| **On-Device OCR** | `google_mlkit_text_recognition` (bundled model option) | MIT wrapper (underlying Google ML Kit Terms) | Actively maintained | Yes / Yes | Yes (bundled model) | Runs offline on-device (Latin, Devanagari, etc.); bundled model adds ~4 MB/script per arch vs. unbundled Play Services download (which breaks pure offline first-run!) | **Proposed** (`ADR-010`) — *legal & size review* |
| **Home-Screen Widgets** | `home_widget` + native `AppWidget`/Glance & `WidgetKit` | MIT | Actively maintained | Yes / Yes | Yes | Thin bridge to native widget code; requires Swift/WidgetKit on macOS/Xcode for iOS | **Proposed** (`ADR-013`) |
| **Testing** | Flutter Test (`flutter_test`, `integration_test`) | BSD-3-Clause | Bundled w/ SDK | Yes / Yes | Yes | First-party unit, widget, and integration testing + `mocktail` (if needed, MIT) | **Proposed** (standard w/ `ADR-001`) |
| **Dependency Management** | Flutter Pub (`pub.dev`) | N/A | Bundled w/ SDK | Yes / Yes | Dev-time only | Standard ecosystem lockfile (`pubspec.lock`) | **Accepted** (with `ADR-001`) |

## Key Compatibility Finding — Drift Encryption

Per Drift's official documentation (`drift.simonbinder.eu/platforms/encryption/`):
- With **Drift `>= 2.32.0`** and **`sqlite3 >= 3.x`**, **`SQLite3MultipleCiphers` (`sqlite3mc`)** is selected via Dart build hooks (`hooks.user_defines.sqlite3.source: sqlite3mc`), and legacy `sqlcipher_flutter_libs` / `sqlite3_flutter_libs` must **not** be mixed in (they cause native duplicate symbol collisions, especially on Xcode/iOS).
- This must still be verified in a real Android (Windows) + iOS (macOS/Xcode) build spike in Step 5 before switching `ADR-006` to `Accepted`.

## Explicitly Excluded by Default

- Mandatory cloud backend / BaaS (no Firebase Auth/Firestore required).
- Online AI / LLM APIs for Smart Import or recommendations.
- Advertising SDKs and third-party behavioral analytics / crash-telemetry SDKs.
- Proprietary commercial-trap libraries (`syncfusion_flutter_*`) unless commercial licensing is explicitly reviewed and approved.

## Licensing & Privacy Caveats to Verify Before Adoption

1. **`google_mlkit_text_recognition`:** Wrapper is MIT, but underlying Google ML Kit native SDK terms and Play Services/telemetry behavior must be reviewed before shipping in a strict zero-telemetry offline app.
2. **`rive`:** Runtime package is MIT; verify Rive editor/export plan commercial terms before adopting `.riv` files.
3. **`SQLite3MultipleCiphers`:** Core is MIT, with bundled third-party crypto notices (`THIRD_PARTY_NOTICES.md`) to include in OSS attribution.
4. **No claims of zero network permission until merged manifests are checked:** Third-party plugins can inject permissions during manifest merging.

## Related Documents

- [[SYSTEM_ARCHITECTURE]]
- [[APPLICATION_ARCHITECTURE]]
- [[TECHNICAL_FEASIBILITY_REPORT]]
- [[ENCRYPTION_ARCHITECTURE]]
- [[SMART_IMPORT_ARCHITECTURE]]
- [[ADR_INDEX]]
- [[OPEN_TECHNICAL_DECISIONS]]
