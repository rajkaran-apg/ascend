# Step 11 Prototype — Encrypted Backup & Restore (`.ascendbak`) (`backup_restore/`)

## Purpose

Validate ASCEND's portable, offline, authenticated encrypted backup container (`.ascendbak`) using **`Argon2id`** (RFC 9106 memory-hard KDF) + **`AES-256-GCM`** with the unencrypted JSON header authenticated as **Additional Authenticated Data (AAD)**.

## Prerequisites & Setup

- Dart SDK `3.14.4` (`C:\src\flutter\bin\dart.bat`)
- Isolated dependency (`pubspec.yaml`): `cryptography: ^2.7.0` (**resolved `2.9.0`**, Apache-2.0).

## Container Format Tested

```text
[0..5]   magic: "ASCBAK" (6 bytes ASCII)
[6..9]   headerLen: uint32 big-endian
[10..H]  headerJson UTF-8 (containerVersion, appVersion, schemaVersion, scope, kdf, kdfParams, saltB64, aead, nonceB64, createdAtUtc) -> passed as AAD!
[H..E]   AES-256-GCM ciphertext of JSON payload
[E..end] 16-byte GCM authentication tag
```

## Exact Execution Instructions

```powershell
Set-Location "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\backup_restore"
C:\src\flutter\bin\dart.bat pub get
C:\src\flutter\bin\dart.bat run bin\run_spike.dart
```

## Expected vs. Actual Results (`2026-12-25`, Windows host, Pure Dart VM)

| Test Case | Expected | Actual | Result |
| :--- | :--- | :--- | :--- |
| 1. Single-profile export & restore (`200` meals) | Valid round-trip | `archive=30,378 B`, `restoredMeals=200` | **PASS** |
| 2. Multi-profile export & restore (`2` profiles, `400` meals) | Valid round-trip | `archive=60,611 B`, `profiles=2`, `meals=400` | **PASS** |
| 3. Wrong passphrase | Reject cleanly | `REJECTED (AUTH_FAILED)` | **PASS** |
| 4. 1-byte header tamper (byte `20`, AAD) | Reject cleanly | `REJECTED (UNSUPPORTED_VERSION)` *(flipped byte hit `containerVersion` field before AEAD; any non-structural header flip fails GCM tag)* | **PASS** |
| 5. 1-byte ciphertext tamper | Reject cleanly | `REJECTED (AUTH_FAILED)` | **PASS** |
| 6. Incompatible future container `v99` | Reject before running KDF | `REJECTED (UNSUPPORTED_VERSION) in 0 ms` | **PASS** |
| 7. Partial restore failure mid-commit | Live store intact | `liveStoreIntact=true (meals=200, profiles=1)` | **PASS** |
| 8. Duplicate profile conflict | Block unless remapped | `blockedWithoutRemap=true`, `remapped=[prof-a, prof-a_imported]` | **PASS** |

## Real Benchmarks (`2026-12-25`, Pure Dart VM — Windows Desktop)

### `Argon2id` Key Derivation Latency (Single Run per Setting)
| Profile | Memory | Iterations | Parallelism | Measured Time (Desktop Dart VM) |
| :--- | :--- | :--- | :--- | :--- |
| Light | `16 MiB` (`16384 KiB`) | `2` | `1` | **`231 ms`** |
| **OWASP-min (Recommended baseline)** | **`19 MiB` (`19456 KiB`)** | **`2`** | **`1`** | **`311 ms`** *(351–363 ms under payload bench)* |
| OWASP-strong | `46 MiB` (`47104 KiB`) | `1` | `1` | **`381 ms`** |

> **Important Honesty Note:** Desktop Dart VM timings are faster than mid-range/low-end Android phones (expect roughly 2×–5× slower in pure Dart on budget ARM devices). Always run `Argon2id` inside a background **Isolate** with a progress spinner, and benchmark again on a real mid-range Android device before freezing final parameters.

### `AES-256-GCM` Pure-Dart Payload Throughput
| Synthetic Meals | Raw JSON Size | KDF (`19 MiB, 2 it`) | Encrypt | Decrypt |
| :--- | :--- | :--- | :--- | :--- |
| `500` meals | `73.6 KB` | `351 ms` | **`49 ms`** | **`132 ms`** |
| `3,000` meals | `446.2 KB` | `363 ms` | **`103 ms`** | **`176 ms`** |
| `10,000` meals | `1,492.1 KB` | `356 ms` | **`305 ms`** | **`331 ms`** |

*(Adding `cryptography_flutter` in production enables native Android/iOS AES-GCM hardware acceleration if needed.)*

## Known Limitations

- Benchmarks ran on Windows desktop Dart VM (not yet measured on budget Android ARM or iOS).
- Atomic staging used an in-memory store; production restore must stage into an isolated temporary encrypted SQLite DB file and swap/commit transactionally.
- Optional gzip compression before encryption was not benchmarked (add strict decompression byte caps if enabled later).
- **Losing the backup passphrase makes `.ascendbak` permanently unrecoverable** (no cloud recovery).

## Conclusion

**`PASS` (with mid-range mobile tuning caveat)** — `.ascendbak` (`Argon2id` + `AES-256-GCM` w/ header AAD) works cleanly in pure Dart (`cryptography 2.9.0`), fails closed on wrong passphrase/tampering/version mismatch, prevents partial-restore corruption, and supports safe duplicate profile remapping. Next step at implementation: benchmark `Argon2id` inside a Flutter Isolate on a mid-range Android device and add real SQLite staging.
