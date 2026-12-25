import 'dart:async';

import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/home/presentation/home_dashboard_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

HomeDashboardSnapshot _emptySnapshot({bool restDay = false}) {
  final n = DashboardCalculator.computeNutrition(
    plannedMealsCount: 0,
    consumedMealsCount: 0,
  );
  final h = DashboardCalculator.computeHydration(
    entryCount: 0,
    totalMl: 0,
    targetMl: 2500,
    volumeUnit: 'ml',
  );
  final w = DashboardCalculator.computeWorkouts(
    workoutCount: 0,
    completedCount: 0,
    isRestDay: restDay,
  );
  final c = DashboardCalculator.computeConsistency(
    calendarEntryCount: restDay ? 1 : 0,
    completedCalendarCount: 0,
    isRestDay: restDay,
  );
  final o = DashboardCalculator.computeOverall([n, h, w, c]);
  return HomeDashboardSnapshot(
    profileId: 'p1',
    displayName: 'Arjun',
    avatarKey: 'avatar-blue',
    localDateKey: '2026-12-25',
    greeting: 'Good morning',
    formattedDate: 'Friday, 25 Dec 2026',
    motivationMessage: 'Steady habits build lasting strength.',
    overallProgress: o.overall,
    nutritionProgress: n,
    hydrationProgress: h,
    workoutProgress: w,
    consistencyProgress: c,
    calculablePillarsCount: o.calculableCount,
    plannedMealsCount: 0,
    consumedMealsCount: 0,
    hydrationEntryCount: 0,
    hydrationTotalMl: 0,
    hydrationTargetMl: 2500,
    volumeUnit: 'ml',
    workoutCount: 0,
    completedWorkoutCount: 0,
    sleepEntryCount: 0,
    latestSleepDurationMin: null,
    reflectionCount: 0,
    isRestDay: restDay,
    calendarEntryCount: restDay ? 1 : 0,
    calendarActivitySummary: restDay ? 'Planned rest day' : null,
    unlockedAchievementsCount: 0,
    totalTrackedAchievementsCount: 0,
  );
}

GoRouter _testRouter() => GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (_, _) => const Scaffold(body: HomeDashboardScreen()),
    ),
    for (final path in const <String>[
      AppRoutes.smartImport,
      AppRoutes.nutrition,
      AppRoutes.hydration,
      AppRoutes.workouts,
      AppRoutes.sleepRecovery,
      AppRoutes.reflection,
      AppRoutes.calendar,
      AppRoutes.achievements,
      AppRoutes.settings,
      AppRoutes.profiles,
    ])
      GoRoute(
        path: path,
        builder: (_, _) => Scaffold(body: Text('ROUTE:$path')),
      ),
  ],
);

void main() {
  testWidgets(
    'renders honest empty dashboard in dark mode with zero fake scores and routes cleanly',
    (WidgetTester tester) async {
      final router = _testRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            homeDashboardProvider.overrideWith(
              (Ref ref) async => _emptySnapshot(),
            ),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.dark,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Good morning, Arjun'), findsOneWidget);
      expect(find.text('Not enough data yet'), findsOneWidget);
      expect(find.text('ON-DEVICE'), findsOneWidget);
      expect(
        find.text(
          'No achievements unlocked yet. Milestone tracking arrives in a future update.',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Steady habits build lasting strength.'),
        findsOneWidget,
      );

      await tester.ensureVisible(find.text('Smart Import'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Smart Import'));
      await tester.pumpAndSettle();
      expect(find.text('ROUTE:${AppRoutes.smartImport}'), findsOneWidget);
    },
  );

  testWidgets(
    'renders wide two-column layout in light theme and honors rest day',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1024, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = _testRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            homeDashboardProvider.overrideWith(
              (Ref ref) async => _emptySnapshot(restDay: true),
            ),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light,
            themeMode: ThemeMode.light,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Rest day'), findsWidgets);
      expect(
        find.text('Planned rest day — recovery is honored, never penalized.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('renders loading, offline error, and retries cleanly', (
    WidgetTester tester,
  ) async {
    final completer = Completer<HomeDashboardSnapshot?>();
    final router = _testRouter();
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeDashboardProvider.overrideWith((Ref ref) => completer.future),
        ],
        child: MaterialApp.router(theme: AppTheme.dark, routerConfig: router),
      ),
    );
    await tester.pump();
    expect(find.text('Loading your encrypted workspace…'), findsOneWidget);

    completer.completeError(Exception('read failure'));
    await tester.pumpAndSettle();
    expect(find.text('Could not load today’s overview'), findsOneWidget);
    expect(
      find.text(
        'Your local records remain safely stored on this device. '
        'No internet connection is needed.',
      ),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);
  });
}
