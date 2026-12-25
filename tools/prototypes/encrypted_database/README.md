# Step 11 Prototype — Encrypted Database (`encrypted_database/`)

## Purpose

Validate `drift` + `sqlite3` + **`SQLite3MultipleCiphers` (`sqlite3mc`)** via **Dart build hooks** (`hooks.user_defines.sqlite3.source: sqlite3mc`) on Dart `3.14.4` / Flutter `3.50.4` — verifying encryption at rest, `FTS5` availability, wrong-key/no-key fail-closed behavior, forward migrations, 2-profile isolation, Drift compatibility, and performance with 20,000 encrypted rows.

## Prerequisites & Setup

- Dart SDK `3.14.4` (`C:\src\flutter\bin\dart.bat`)
- Isolated dependencies (`pubspec.yaml`): `drift: 2.36.0` (MIT), `sqlite3: 3.9.4` (MIT), `path: 1.9.1` (BSD-3-Clause), with:
  ```yaml
  hooks:
    user_defines:
      sqlite3:
        source: sqlite3mc
  ```
- Legacy `sqlcipher_flutter_libs` and `sqlite3_flutter_libs` are **NOT** included (avoids duplicate native symbol collisions).

## Test Data (100% Synthetic)

- 2 synthetic profiles (`prof-a` "Arjun Demo", `prof-b` "Meera Demo")
- Secret marker string `ASCEND_SECRET_PANEER_TIKKA_98765` and note `Private reflection note ALPHA`
- Performance dataset: `10,000` synthetic `meal_logs` + `10,000` synthetic `hydration_logs` (`20,000` rows total)
- Key: 256-bit cryptographically random key generated via `Random.secure()` (never hardcoded)

## Exact Execution Instructions

```powershell
Set-Location "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\encrypted_database"
C:\src\flutter\bin\dart.bat pub get
C:\src\flutter\bin\dart.bat run bin\run_spike.dart
```

## Expected vs. Actual Results (`2026-12-25`, Windows host, Dart VM)

| Check | Expected | Actual | Result |
| :--- | :--- | :--- | :--- |
| Native build hook compiles `sqlite3mc` on Dart `3.14.4` | Compiles cleanly | `SQLite 3.54.1` / **`SQLite3 Multiple Ciphers 2.8.0`** | **PASS** |
| Default cipher reported | Modern AEAD cipher | **`PRAGMA cipher: chacha20`** | **PASS** |
| `FTS5` compiled into `sqlite3mc` binary | `true` | **`true`** | **PASS** |
| Raw `.db` & `.db-wal` plaintext scan | `false` | `db: false \| note: false \| wal: false` | **PASS** |
| Plaintext SQLite header magic check | `false` | **`false`** | **PASS** |
| Wrong key fails closed | Rejected | `SqliteException(26): file is not a database` | **PASS** |
| No-key plain open fails closed | Rejected | **`true`** | **PASS** |
| Forward migration `v1 → v2` | Version `2`, data preserved | `user_version=2`, `preserved rows=2` | **PASS** |
| Drift `NativeDatabase` read on encrypted DB | Reads `prof-a` row | **`1` row returned** | **PASS** |
| Cross-profile forged lookup (`prof-b` requesting `m-a1`) | `0` rows | **`0` rows** | **PASS** |
| Cascade delete (`DELETE prof-a`) | `prof-a=0`, `prof-b=1` | **`prof-a=0 \| prof-b=1`** | **PASS** |
| Post-benchmark plaintext scan (`"Synthetic Meal 042"`) | `false` | **`false`** | **PASS** |

## Real Performance Benchmarks (`20,000` Encrypted Rows, Windows Host)

- **Bulk transactional insert (`10,000` meals + `10,000` hydration):** **`170 ms`**
- **Encrypted DB size on disk (after WAL truncate):** **`2,039,808 bytes` (`1.95 MB`)**
- **Annual grouped aggregation (`SUM` by day across 10k rows, avg of 20 runs):** **`4.60 ms`**
- **Indexed single-day aggregation (avg of 100 runs):** **`0.052 ms`**

## Key Storage Evaluation (`flutter_secure_storage` v10/v11)

- **Platform target:** Android Keystore / Apple Keychain.
- **CRITICAL SECURITY CATCH (verified via upstream docs `2026-12-25`):**
  1. `encryptedSharedPreferences` is **deprecated/removed** in `flutter_secure_storage` v10/v11 (replaced by native RSA-OAEP + AES-GCM ciphers; requires `minSdk >= 23`, ASCEND uses `26`).
  2. **`resetOnError` defaults to `true` in v10+!** For the ASCEND Database Encryption Key (DEK), **you MUST explicitly set `resetOnError: false`** and fail closed with a recovery screen — otherwise a transient Keystore glitch would silently wipe the DEK and render the encrypted DB permanently unreadable.
  3. On iOS, Keychain items can survive app uninstall/reinstall while `ascend.db` is deleted — handle orphaned key detection on fresh launch.
- **Not hardcoded:** Keys are never stored in source code, `SharedPreferences`, logs, or plaintext config.

## Known Limitations

- Verified on **Windows host Dart VM** (desktop x64). Android `release` APK build with **R8/ProGuard** and NDK ABI compilation of `sqlite3mc` build hooks has **not** yet been executed inside a Flutter app spike.
- **iOS Xcode build & Keychain runtime:** **`NOT TESTED`** (Windows host).
- `SQLite3MultipleCiphers` bundles third-party crypto notices (`MIT` core + bundled component licenses) that must be included in `THIRD_PARTY_NOTICES.md` before release.
- Does **not** protect against root/jailbreak runtime memory inspection while unlocked.

## Conclusion

**`PARTIAL`** — Core `drift 2.36.0` + `sqlite3 3.9.4` + `sqlite3mc 2.8.0` (`chacha20`, `FTS5`, fail-closed wrong key, migration, 2-profile isolation, `0.052 ms` indexed query) **`PASS`** cleanly on Dart `3.14.4`. Pending before flipping `ADR-006` to final production `Accepted`: **Flutter Android release (R8) build spike** and **iOS Xcode build (`NOT TESTED`)**.
