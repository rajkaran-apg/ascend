import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Profile-scoped repository for food definitions, meal headers, and entries.
///
/// Every query, update, and delete requires [profileId] so one profile can
/// never read, modify, or delete another profile's foods or meal logs.
class NutritionFoundationRepository {
  NutritionFoundationRepository(this._db, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  Future<Food> createCustomFood({
    required String profileId,
    required String name,
    String category = 'general',
    String servingUnitLabel = '100g',
    double servingSizeG = 100.0,
    double? caloriesKcal,
    double? proteinG,
    double? carbsG,
    double? fatG,
    double? fiberG,
    String verificationStatus = 'user_entered',
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.foods)
        .insertReturning(
          FoodsCompanion.insert(
            id: _uuid.v4(),
            profileId: Value(profileId),
            name: name.trim(),
            category: Value(category),
            servingUnitLabel: Value(servingUnitLabel),
            servingSizeG: Value(servingSizeG),
            caloriesKcal: Value(caloriesKcal),
            proteinG: Value(proteinG),
            carbsG: Value(carbsG),
            fatG: Value(fatG),
            fiberG: Value(fiberG),
            dataSource: const Value('user_entered'),
            verificationStatus: Value(verificationStatus),
            isCustom: const Value(true),
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  /// Lists foods visible to [profileId] (future seed foods + own custom foods).
  Future<List<Food>> listVisibleFoods(String profileId) {
    return (_db.select(_db.foods)
          ..where(
            ($FoodsTable tbl) =>
                tbl.profileId.isNull() | tbl.profileId.equals(profileId),
          )
          ..orderBy([($FoodsTable tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  /// Updates a custom food strictly owned by [profileId].
  Future<bool> updateCustomFood({
    required String profileId,
    required String foodId,
    String? name,
    double? caloriesKcal,
    double? proteinG,
    DateTime? now,
  }) async {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    final updated =
        await (_db.update(_db.foods)..where(
              ($FoodsTable tbl) =>
                  tbl.id.equals(foodId) &
                  tbl.profileId.equals(profileId) &
                  tbl.isCustom.equals(true),
            ))
            .write(
              FoodsCompanion(
                name: name == null ? const Value.absent() : Value(name.trim()),
                caloriesKcal: caloriesKcal == null
                    ? const Value.absent()
                    : Value(caloriesKcal),
                proteinG: proteinG == null
                    ? const Value.absent()
                    : Value(proteinG),
                updatedAt: Value(epochMs),
              ),
            );
    return updated > 0;
  }

  Future<bool> deleteCustomFood({
    required String profileId,
    required String foodId,
  }) async {
    final deleted =
        await (_db.delete(_db.foods)..where(
              ($FoodsTable tbl) =>
                  tbl.id.equals(foodId) &
                  tbl.profileId.equals(profileId) &
                  tbl.isCustom.equals(true),
            ))
            .go();
    return deleted > 0;
  }

  Future<MealRecord> createMealRecord({
    required String profileId,
    required String localDateKey,
    required String mealSlot,
    required String status, // 'planned' | 'consumed'
    String? notes,
    DateTime? loggedAt,
  }) {
    final epochMs = (loggedAt ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.mealRecords)
        .insertReturning(
          MealRecordsCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            mealSlot: mealSlot,
            loggedAt: epochMs,
            status: Value(status),
            notes: Value(notes),
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  /// Adds an entry to [mealRecordId] strictly verifying profile ownership.
  Future<MealEntry> addMealEntry({
    required String profileId,
    required String mealRecordId,
    String? foodId,
    required String foodNameSnapshot,
    required double quantity,
    required String servingUnitLabel,
    double? caloriesSnapshot,
    double? proteinGSnapshot,
    double? carbsGSnapshot,
    double? fatGSnapshot,
    double? fiberGSnapshot,
    DateTime? now,
  }) async {
    return _db.transaction(() async {
      final meal =
          await (_db.select(_db.mealRecords)..where(
                ($MealRecordsTable tbl) =>
                    tbl.id.equals(mealRecordId) &
                    tbl.profileId.equals(profileId),
              ))
              .getSingleOrNull();
      if (meal == null) {
        throw const DatabaseFailure(
          DatabaseFailureCode.recordNotFound,
          'Meal record not found for active profile.',
        );
      }

      final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
      return _db
          .into(_db.mealEntries)
          .insertReturning(
            MealEntriesCompanion.insert(
              id: _uuid.v4(),
              profileId: profileId,
              mealRecordId: mealRecordId,
              foodId: Value(foodId),
              foodNameSnapshot: foodNameSnapshot,
              quantity: quantity,
              servingUnitLabel: servingUnitLabel,
              caloriesSnapshot: Value(caloriesSnapshot),
              proteinGSnapshot: Value(proteinGSnapshot),
              carbsGSnapshot: Value(carbsGSnapshot),
              fatGSnapshot: Value(fatGSnapshot),
              fiberGSnapshot: Value(fiberGSnapshot),
              createdAt: epochMs,
              updatedAt: epochMs,
            ),
          );
    });
  }

  Future<List<MealRecord>> listMealsForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.mealRecords)
          ..where(
            ($MealRecordsTable tbl) =>
                tbl.profileId.equals(profileId) &
                tbl.localDateKey.equals(localDateKey),
          )
          ..orderBy([
            ($MealRecordsTable tbl) => OrderingTerm.asc(tbl.loggedAt),
          ]))
        .get();
  }

  Future<MealRecord?> getMealById({
    required String profileId,
    required String mealRecordId,
  }) {
    return (_db.select(_db.mealRecords)..where(
          ($MealRecordsTable tbl) =>
              tbl.id.equals(mealRecordId) & tbl.profileId.equals(profileId),
        ))
        .getSingleOrNull();
  }

  Future<List<MealEntry>> listEntriesForMeal({
    required String profileId,
    required String mealRecordId,
  }) {
    return (_db.select(_db.mealEntries)..where(
          ($MealEntriesTable tbl) =>
              tbl.profileId.equals(profileId) &
              tbl.mealRecordId.equals(mealRecordId),
        ))
        .get();
  }

  Future<bool> updateMealStatus({
    required String profileId,
    required String mealRecordId,
    required String status,
    DateTime? now,
  }) async {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    final updated =
        await (_db.update(_db.mealRecords)..where(
              ($MealRecordsTable tbl) =>
                  tbl.id.equals(mealRecordId) & tbl.profileId.equals(profileId),
            ))
            .write(
              MealRecordsCompanion(
                status: Value(status),
                updatedAt: Value(epochMs),
              ),
            );
    return updated > 0;
  }

  Future<bool> deleteMealRecord({
    required String profileId,
    required String mealRecordId,
  }) async {
    final deleted =
        await (_db.delete(_db.mealRecords)..where(
              ($MealRecordsTable tbl) =>
                  tbl.id.equals(mealRecordId) & tbl.profileId.equals(profileId),
            ))
            .go();
    return deleted > 0;
  }
}
