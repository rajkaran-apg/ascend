import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/features/home/data/drift_dashboard_repository.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable local clock provider so dashboard greetings, date keys, and
/// daily motivation are deterministic in automated tests.
final dashboardClockProvider = Provider<DateTime Function()>(
  (Ref ref) => DateTime.now,
);

/// Profile-scoped dashboard aggregation repository wired to existing
/// encrypted foundation repositories.
final dashboardRepositoryProvider = Provider<DashboardRepository>((Ref ref) {
  return DriftDashboardRepository(
    profiles: ref.watch(profileManagementRepositoryProvider),
    nutrition: ref.watch(nutritionFoundationRepositoryProvider),
    hydration: ref.watch(hydrationFoundationRepositoryProvider),
    workouts: ref.watch(workoutFoundationRepositoryProvider),
    wellbeing: ref.watch(wellbeingFoundationRepositoryProvider),
    hydrationDetails: ref.watch(hydrationRepositoryProvider),
  );
});

/// Reactive Home Dashboard loader scoped strictly to [activeProfileIdProvider].
///
/// Automatically clears & reloads whenever the active profile changes or locks,
/// preventing stale cross-profile values from appearing during transitions.
final homeDashboardProvider = FutureProvider<HomeDashboardSnapshot?>(
  (Ref ref) async {
    final activeProfileId = ref.watch(activeProfileIdProvider);
    if (activeProfileId == null) return null;

    final now = ref.watch(dashboardClockProvider)();
    final repo = ref.watch(dashboardRepositoryProvider);
    return repo.loadTodaySnapshot(profileId: activeProfileId, now: now);
  },
  // Surface local storage errors immediately instead of silent backoff retries.
  retry: (int retryCount, Object error) => null,
);
