import 'package:ascend_app/core/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Profile-scoped repository for water intake records.
class HydrationFoundationRepository {
  HydrationFoundationRepository(this._db, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  Future<HydrationRecord> addEntry({
    required String profileId,
    required String localDateKey,
    required int amountMl,
    String displayUnit = 'ml',
    String? note,
    DateTime? loggedAt,
  }) {
    final epochMs = (loggedAt ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.hydrationRecords)
        .insertReturning(
          HydrationRecordsCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            amountMl: amountMl,
            displayUnit: Value(displayUnit),
            loggedAt: epochMs,
            note: Value(note),
          ),
        );
  }

  Future<List<HydrationRecord>> listForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.hydrationRecords)
          ..where(
            ($HydrationRecordsTable tbl) =>
                tbl.profileId.equals(profileId) &
                tbl.localDateKey.equals(localDateKey),
          )
          ..orderBy([
            ($HydrationRecordsTable tbl) => OrderingTerm.asc(tbl.loggedAt),
          ]))
        .get();
  }

  Future<bool> updateAmount({
    required String profileId,
    required String entryId,
    required int amountMl,
  }) async {
    final updated =
        await (_db.update(_db.hydrationRecords)..where(
              ($HydrationRecordsTable tbl) =>
                  tbl.id.equals(entryId) & tbl.profileId.equals(profileId),
            ))
            .write(HydrationRecordsCompanion(amountMl: Value(amountMl)));
    return updated > 0;
  }

  Future<bool> deleteEntry({
    required String profileId,
    required String entryId,
  }) async {
    final deleted =
        await (_db.delete(_db.hydrationRecords)..where(
              ($HydrationRecordsTable tbl) =>
                  tbl.id.equals(entryId) & tbl.profileId.equals(profileId),
            ))
            .go();
    return deleted > 0;
  }
}
