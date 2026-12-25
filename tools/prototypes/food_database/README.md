# Step 11 Prototype — Offline Food Database (`food_database/`)

## Purpose

Evaluate legally redistributable offline food datasets (including Indian & regional coverage), validate a normalized SQLite schema preserving unknown nutrients as `NULL` and separating provenance (`VERIFIED`, `ESTIMATED`, `USER_ENTERED`), and benchmark search latency on a **10,000-row synthetic catalog** with `FTS5` aliases and serving conversions.

## Dataset Licensing & Redistribution Evaluation (`2026-12-25`)

| Dataset | Indian / Regional Coverage | License / Terms | Redistribution Allowed? | Recommendation |
| :--- | :--- | :--- | :--- | :--- |
| **IFCT 2017 (ICMR–NIN, India)** | **Excellent** (500+ raw Indian staples, regional names) | **Proprietary / All Rights Reserved** (govt publication, no open-data license) | **NO without explicit written ICMR-NIN permission** | **Do NOT bundle/scrape.** Request formal permission from ICMR-NIN first, or exclude. |
| **USDA FoodData Central (SR Legacy / Foundation)** | Limited Indian dishes, strong base ingredients | **CC0 1.0 Universal** (Public Domain) | **YES — unrestricted, commercial OK** (attribution good practice) | **Primary legally clean base** for whole ingredients & global staples. |
| **Open Food Facts** | Growing Indian packaged products & barcodes | **ODbL** (Open Database License — **Share-Alike**) | **YES under ODbL terms** (attribution + derived DB must stay open/ODbL) | **Optional secondary source** only if legal confirms ODbL separation from user DB (`app/mobile` DB stays closed/encrypted!). |
| **Original Curated Indian Staple Set + User Custom Foods** | Targeted everyday Indian dishes (`roti`, `dal`, `paneer`, `dahi`, `poha`, `idli`) | **First-party owned / derived from CC0 ingredients** | **YES — zero third-party copyright risk** | **Recommended v1.0 launch strategy:** USDA CC0 base + clearly tagged `ESTIMATED` composite recipes from CC0 ingredients + custom user foods! |

> **Legal Warning:** Do **not** scrape commercial nutrition apps (HealthifyMe, MyFitnessPal, etc.) or redistribute IFCT 2017 PDF/GitHub mirrors without legal clearance.

## Prerequisites & Setup

- Dart SDK `3.14.4` (`C:\src\flutter\bin\dart.bat`)
- Isolated dependency (`pubspec.yaml`): `sqlite3: 3.9.4` (MIT), `path: 1.9.1` (BSD-3-Clause).
- **Test Data:** 10,000 **100% synthetic** food rows inspired by Indian & global staples (`roti`/`phulka`, `toor dal`/`arhar dal`, `paneer`, `chawal`, `dahi`, `kela`, `anda`, oats, chicken breast), with intentional `NULL` fiber values on paneer & masoor dal to verify unknown preservation. **Not copied from IFCT 2017 or any copyrighted DB.**

## Exact Execution Instructions

```powershell
Set-Location "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\food_database"
C:\src\flutter\bin\dart.bat pub get
C:\src\flutter\bin\dart.bat run bin\run_spike.dart
```

## Expected vs. Actual Results (`2026-12-25`, Windows host, Dart VM)

| Check / Benchmark | Result |
| :--- | :--- |
| Seed `10,000` foods + aliases + servings + `FTS5` index | **`594 ms`** |
| Unencrypted SQLite DB file size (`10,000` rows) | **`5,529,600 bytes` (`5.27 MB`)** |
| Unknown nutrient preservation (`food-2` Paneer fiber) | **`null`** (NOT fabricated `0`) \| status=`VERIFIED` |
| Serving conversion math (`2 katori Toor Dal = 300.0g`) | **`336.0 kcal`, `20.4 g protein`** |
| Custom food isolation (`prof-b` seeing `prof-a` custom food) | **`0` rows** |
| **`FTS5 unicode61` prefix search (avg of `600` queries)** | **`0.357 ms / query`** |
| `LIKE %term%` alias `JOIN` (avg of `600` queries) | **`24.780 ms / query`** (**`69×` slower than FTS5!**) |

## Known Limitations

- Benchmarks used unencrypted standalone `sqlite3` (expect small cipher overhead inside encrypted `ascend.db`, or keep the read-only seed catalog in a separate unencrypted asset DB while keeping user custom foods inside encrypted `ascend.db`!).
- Actual USDA FoodData Central JSON/CSV curation and Devanagari Unicode search normalization were not yet executed.

## Conclusion

**`PASS` (for schema, provenance, and search performance)** — `FTS5` delivers sub-millisecond (`0.357 ms`) bilingual transliterated alias search across 10,000 foods in only `5.27 MB`. Legally defensible v1.0 recommendation: **USDA FoodData Central (CC0)** base ingredients + **first-party derived Indian composite staples** (tagged `ESTIMATED` unless lab-verified) + **user-created custom foods**, with formal written permission required before ever bundling IFCT 2017.
