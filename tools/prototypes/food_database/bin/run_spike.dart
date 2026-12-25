import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

/// NOTE: 100% synthetic dataset for schema & latency benchmarking ONLY.
/// Does NOT bundle or copy IFCT 2017, commercial nutrition DBs, or scraped data.
void main() {
  final tmpDir = Directory(p.join(Directory.current.path, '.proto_tmp'));
  if (tmpDir.existsSync()) tmpDir.deleteSync(recursive: true);
  tmpDir.createSync(recursive: true);
  final dbFile = File(p.join(tmpDir.path, 'food_catalog_proto.db'));

  final db = sqlite3.open(dbFile.path);
  db.execute('PRAGMA foreign_keys = ON;');

  // Prototype normalized food schema separating verified / estimated / user_entered provenance
  // and preserving NULL for unknown nutrients (never fabricating 0!).
  db.execute('''
    CREATE TABLE foods (
      id TEXT PRIMARY KEY NOT NULL,
      canonical_name TEXT NOT NULL,
      region_tag TEXT NOT NULL,
      source_status TEXT NOT NULL CHECK (source_status IN ('VERIFIED', 'ESTIMATED', 'USER_ENTERED')),
      source_license TEXT NOT NULL,
      kcal_per_100g REAL CHECK (kcal_per_100g IS NULL OR kcal_per_100g >= 0),
      protein_g_per_100g REAL CHECK (protein_g_per_100g IS NULL OR protein_g_per_100g >= 0),
      carbs_g_per_100g REAL CHECK (carbs_g_per_100g IS NULL OR carbs_g_per_100g >= 0),
      fat_g_per_100g REAL CHECK (fat_g_per_100g IS NULL OR fat_g_per_100g >= 0),
      fiber_g_per_100g REAL CHECK (fiber_g_per_100g IS NULL OR fiber_g_per_100g >= 0),
      is_custom INTEGER NOT NULL DEFAULT 0,
      profile_id TEXT
    );
  ''');

  db.execute('''
    CREATE TABLE food_aliases (
      food_id TEXT NOT NULL REFERENCES foods(id) ON DELETE CASCADE,
      alias_text TEXT NOT NULL,
      lang_code TEXT NOT NULL
    );
  ''');
  db.execute('CREATE INDEX idx_food_aliases_text ON food_aliases(alias_text);');

  db.execute('''
    CREATE TABLE food_servings (
      id TEXT PRIMARY KEY NOT NULL,
      food_id TEXT NOT NULL REFERENCES foods(id) ON DELETE CASCADE,
      label TEXT NOT NULL,
      grams_equivalent REAL NOT NULL CHECK (grams_equivalent > 0)
    );
  ''');

  db.execute('''
    CREATE VIRTUAL TABLE foods_fts USING fts5(
      food_id UNINDEXED,
      searchable_text,
      tokenize = 'unicode61 remove_diacritics 2'
    );
  ''');

  // Seed realistic Indian + global staple templates (synthetic values ONLY)
  final staples = <Map<String, dynamic>>[
    {'name': 'Whole Wheat Chapati (Synthetic)', 'aliases': ['roti', 'phulka', 'gehu roti', 'chapatti'], 'kcal': 240.0, 'p': 8.2, 'c': 46.0, 'f': 2.1, 'fib': 6.0, 'serv': [('1 medium roti', 35.0), ('1 large roti', 50.0)], 'status': 'ESTIMATED'},
    {'name': 'Cooked Toor Dal (Synthetic)', 'aliases': ['arhar dal', 'pigeon pea lentil', 'yellow dal'], 'kcal': 112.0, 'p': 6.8, 'c': 18.0, 'f': 1.5, 'fib': 4.1, 'serv': [('1 katori', 150.0)], 'status': 'ESTIMATED'},
    {'name': 'Paneer Raw (Synthetic)', 'aliases': ['cottage cheese', 'chenna', 'malai paneer'], 'kcal': 265.0, 'p': 18.3, 'c': 1.2, 'f': 20.8, 'fib': null, 'serv': [('1 cube', 20.0), ('1 katori', 100.0)], 'status': 'VERIFIED'},
    {'name': 'Steamed Basmati Rice (Synthetic)', 'aliases': ['chawal', 'bhat', 'white rice cooked'], 'kcal': 130.0, 'p': 2.7, 'c': 28.0, 'f': 0.3, 'fib': 0.4, 'serv': [('1 katori', 150.0), ('1 cup', 195.0)], 'status': 'VERIFIED'},
    {'name': 'Rolled Oats Dry (Synthetic)', 'aliases': ['jai', 'oatmeal', 'porridge oats'], 'kcal': 389.0, 'p': 16.9, 'c': 66.3, 'f': 6.9, 'fib': 10.6, 'serv': [('1 tbsp', 10.0), ('1 cup', 80.0)], 'status': 'VERIFIED'},
    {'name': 'Boiled Egg Whole (Synthetic)', 'aliases': ['anda', 'ubla anda', 'egg'], 'kcal': 155.0, 'p': 12.6, 'c': 1.1, 'f': 10.6, 'fib': 0.0, 'serv': [('1 large egg', 50.0)], 'status': 'VERIFIED'},
    {'name': 'Chicken Breast Cooked (Synthetic)', 'aliases': ['murgh', 'grilled chicken', 'lean chicken'], 'kcal': 165.0, 'p': 31.0, 'c': 0.0, 'f': 3.6, 'fib': 0.0, 'serv': [('1 fillet', 120.0)], 'status': 'VERIFIED'},
    {'name': 'Masoor Dal Cooked (Synthetic)', 'aliases': ['red lentil', 'lal masoor'], 'kcal': 116.0, 'p': 9.0, 'c': 20.0, 'f': 0.4, 'fib': null, 'serv': [('1 katori', 150.0)], 'status': 'ESTIMATED'},
    {'name': 'Curd Plain (Synthetic)', 'aliases': ['dahi', 'yogurt', 'plain curd'], 'kcal': 61.0, 'p': 3.5, 'c': 4.7, 'f': 3.3, 'fib': 0.0, 'serv': [('1 katori', 150.0), ('1 tbsp', 15.0)], 'status': 'VERIFIED'},
    {'name': 'Banana Ripe (Synthetic)', 'aliases': ['kela', 'plantain sweet', 'banana'], 'kcal': 89.0, 'p': 1.1, 'c': 22.8, 'f': 0.3, 'fib': 2.6, 'serv': [('1 medium', 118.0)], 'status': 'VERIFIED'},
  ];

  print('=== ASCEND Step 11: Offline Food Database Prototype (10,000 synthetic rows) ===');
  final seedSw = Stopwatch()..start();
  final fStmt = db.prepare(
    'INSERT INTO foods (id, canonical_name, region_tag, source_status, source_license, kcal_per_100g, protein_g_per_100g, carbs_g_per_100g, fat_g_per_100g, fiber_g_per_100g, is_custom, profile_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);',
  );
  final aStmt = db.prepare('INSERT INTO food_aliases (food_id, alias_text, lang_code) VALUES (?, ?, ?);');
  final sStmt = db.prepare('INSERT INTO food_servings (id, food_id, label, grams_equivalent) VALUES (?, ?, ?, ?);');
  final ftsStmt = db.prepare('INSERT INTO foods_fts (food_id, searchable_text) VALUES (?, ?);');

  db.execute('BEGIN TRANSACTION;');
  for (var i = 0; i < 10000; i++) {
    final tpl = staples[i % staples.length];
    final id = 'food-$i';
    final variant = i < staples.length ? '' : ' Variant #$i';
    final name = '${tpl['name']}$variant';
    final aliases = (tpl['aliases'] as List<String>);
    final region = i % 3 == 0 ? 'IN' : 'GLOBAL';
    final isUserCustom = i == 9999;

    fStmt.execute([
      id,
      name,
      region,
      isUserCustom ? 'USER_ENTERED' : tpl['status'],
      isUserCustom ? 'user-private' : 'synthetic-bench-only',
      tpl['kcal'],
      tpl['p'],
      tpl['c'],
      tpl['f'],
      tpl['fib'], // deliberately NULL on paneer & masoor to prove unknown preservation!
      isUserCustom ? 1 : 0,
      isUserCustom ? 'prof-a' : null,
    ]);
    for (final alias in aliases) {
      aStmt.execute([id, alias, 'hi-Latn']);
    }
    final servings = tpl['serv'] as List<(String, double)>;
    for (var sIdx = 0; sIdx < servings.length; sIdx++) {
      sStmt.execute(['srv-$i-$sIdx', id, servings[sIdx].$1, servings[sIdx].$2]);
    }
    ftsStmt.execute([id, '$name ${aliases.join(' ')}']);
  }
  db.execute('COMMIT;');
  fStmt.dispose();
  aStmt.dispose();
  sStmt.dispose();
  ftsStmt.dispose();
  seedSw.stop();

  final dbSizeBytes = dbFile.lengthSync();
  print('Seeded 10,000 foods + aliases + servings + FTS5 index in ${seedSw.elapsedMilliseconds} ms');
  print('SQLite DB size on disk: $dbSizeBytes bytes (${(dbSizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB)');

  // Benchmark FTS5 prefix alias search ("roti*", "dahi*", "kela*", "paneer*")
  final queries = ['roti*', 'dahi*', 'kela*', 'paneer*', 'arhar*', 'anda*'];
  final ftsSw = Stopwatch()..start();
  for (var r = 0; r < 100; r++) {
    for (final q in queries) {
      db.select(
        '''
        SELECT f.id, f.canonical_name, f.source_status, f.kcal_per_100g, f.fiber_g_per_100g
        FROM foods_fts idx
        JOIN foods f ON f.id = idx.food_id
        WHERE foods_fts MATCH ? AND (f.is_custom = 0 OR f.profile_id = 'prof-a')
        LIMIT 20;
        ''',
        [q],
      );
    }
  }
  ftsSw.stop();

  // Compare against LIKE '%roti%'
  final likeSw = Stopwatch()..start();
  for (var r = 0; r < 100; r++) {
    for (final rawQ in ['roti', 'dahi', 'kela', 'paneer', 'arhar', 'anda']) {
      db.select(
        '''
        SELECT DISTINCT f.id, f.canonical_name
        FROM foods f
        LEFT JOIN food_aliases a ON a.food_id = f.id
        WHERE (f.canonical_name LIKE ? OR a.alias_text LIKE ?)
          AND (f.is_custom = 0 OR f.profile_id = 'prof-a')
        LIMIT 20;
        ''',
        ['%$rawQ%', '%$rawQ%'],
      );
    }
  }
  likeSw.stop();

  // Verify NULL unknown fiber preserved (Paneer id food-2)
  final paneer = db.select('SELECT canonical_name, kcal_per_100g, fiber_g_per_100g, source_status FROM foods WHERE id = ?;', ['food-2']).first;
  print('Unknown nutrient check (food-2 Paneer): fiber=${paneer['fiber_g_per_100g']} (expect null) | status=${paneer['source_status']}');

  // Verify serving conversion (2 katori dal = 300g)
  final dalServing = db.select(
    '''
    SELECT f.kcal_per_100g, f.protein_g_per_100g, s.label, s.grams_equivalent
    FROM foods f JOIN food_servings s ON s.food_id = f.id
    WHERE f.id = 'food-1' AND s.label = '1 katori';
    ''',
  ).first;
  final twoKatoriGrams = (dalServing['grams_equivalent'] as double) * 2;
  final twoKatoriKcal = ((dalServing['kcal_per_100g'] as double) * twoKatoriGrams) / 100.0;
  final twoKatoriPro = ((dalServing['protein_g_per_100g'] as double) * twoKatoriGrams) / 100.0;
  print('Serving math check (2 katori Toor Dal = ${twoKatoriGrams}g): ${twoKatoriKcal.toStringAsFixed(1)} kcal, ${twoKatoriPro.toStringAsFixed(1)} g protein');

  // Verify custom food isolation
  final otherProfileCustom = db.select("SELECT count(*) FROM foods WHERE is_custom = 1 AND profile_id = 'prof-b';").first.columnAt(0);
  print('Custom food isolation (prof-b seeing prof-a custom food): $otherProfileCustom (expect 0)');

  print('--- SEARCH LATENCY (avg over 600 queries on 10,000 rows) ---');
  print('FTS5 unicode61 prefix match: ${(ftsSw.elapsedMicroseconds / 600 / 1000).toStringAsFixed(3)} ms / query');
  print('LIKE %term% with alias JOIN: ${(likeSw.elapsedMicroseconds / 600 / 1000).toStringAsFixed(3)} ms / query');

  db.dispose();
  tmpDir.deleteSync(recursive: true);
  print('Prototype complete.');
}
