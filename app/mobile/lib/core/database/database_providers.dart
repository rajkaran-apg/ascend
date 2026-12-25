import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/nutrition_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';
import 'package:ascend_app/shared/repositories/wellbeing_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/workout_foundation_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Default encrypted SQLite filename stored in app-private support directory.
const String kAscendDatabaseFileName = 'ascend.db';

/// Injectable secure key store provider (overridden in unit tests).
final secureKeyStoreProvider = Provider<SecureKeyStore>(
  (Ref ref) => FlutterSecureKeyStore(),
);

/// Key lifecycle manager bound to [secureKeyStoreProvider].
final databaseKeyManagerProvider = Provider<DatabaseKeyManager>(
  (Ref ref) => DatabaseKeyManager(ref.watch(secureKeyStoreProvider)),
);

/// Active database file locator (overridden in tests).
final databaseFileProvider = FutureProvider<File>((Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  return File(p.join(dir.path, kAscendDatabaseFileName));
});

/// Opens the encrypted [AppDatabase] and closes it cleanly on provider dispose.
///
/// Fails closed with [DatabaseFailure] if key retrieval or `sqlite3mc`
/// verification fails — never creates or opens an unencrypted substitute.
final appDatabaseProvider = FutureProvider<AppDatabase>(
  (Ref ref) async {
    final file = await ref.watch(databaseFileProvider.future);
    final keyManager = ref.watch(databaseKeyManagerProvider);
    final hexKey = await keyManager.resolveOrCreateKey(
      databaseFileExists: file.existsSync(),
    );

    final db = await AppDatabase.openEncrypted(file: file, hexKey: hexKey);
    ref.onDispose(() {
      db.close();
    });
    return db;
  },
  // Fail closed immediately: never let Riverpod silently retry a missing key,
  // corrupt DB, or Keystore failure in the background. Retries are explicit
  // and user-initiated via DatabaseStartupStateNotifier.retry().
  retry: (int retryCount, Object error) => null,
);

/// Holds the active profile ID in memory.
///
/// Changing this resets every downstream profile-scoped provider so cached
/// state from a previous profile is never reused.
class ActiveProfileNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? profileId) {
    state = profileId;
  }
}

final activeProfileIdProvider =
    NotifierProvider<ActiveProfileNotifier, String?>(ActiveProfileNotifier.new);

/// Foundation repository providers bound to [appDatabaseProvider].
final profileRepositoryProvider = Provider<ProfileRepository>((Ref ref) {
  final db = ref.watch(appDatabaseProvider).requireValue;
  return ProfileRepository(db);
});

final nutritionFoundationRepositoryProvider =
    Provider<NutritionFoundationRepository>((Ref ref) {
      final db = ref.watch(appDatabaseProvider).requireValue;
      return NutritionFoundationRepository(db);
    });

final hydrationFoundationRepositoryProvider =
    Provider<HydrationFoundationRepository>((Ref ref) {
      final db = ref.watch(appDatabaseProvider).requireValue;
      return HydrationFoundationRepository(db);
    });

final workoutFoundationRepositoryProvider =
    Provider<WorkoutFoundationRepository>((Ref ref) {
      final db = ref.watch(appDatabaseProvider).requireValue;
      return WorkoutFoundationRepository(db);
    });

final wellbeingFoundationRepositoryProvider =
    Provider<WellbeingFoundationRepository>((Ref ref) {
      final db = ref.watch(appDatabaseProvider).requireValue;
      return WellbeingFoundationRepository(db);
    });

/// Lightweight startup state exposed to bootstrap/error handling without
/// forcing database initialization in unrelated pure widget tests.
sealed class DatabaseInitResult {
  const DatabaseInitResult();
}

class DatabaseInitLoading extends DatabaseInitResult {
  const DatabaseInitLoading();
}

class DatabaseInitSuccess extends DatabaseInitResult {
  const DatabaseInitSuccess(this.health);
  final DatabaseHealthStatus health;
}

class DatabaseInitError extends DatabaseInitResult {
  const DatabaseInitError(this.failure);
  final DatabaseFailure failure;
}
