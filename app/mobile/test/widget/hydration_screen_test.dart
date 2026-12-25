import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:ascend_app/core/notifications/local_notification_gateway.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'HydrationScreen renders today progress, quick-add chips, history, and goals/reminders tabs',
    (WidgetTester tester) async {
      final now = DateTime(2026, 12, 25, 10, 0);
      final daySnap = HydrationDaySnapshot(
        localDateKey: '2026-12-25',
        entries: [
          HydrationEntryItem(
            id: 'h1',
            profileId: 'p1',
            localDateKey: '2026-12-25',
            amountMl: 500,
            displayUnit: 'ml',
            loggedAt: DateTime(2026, 12, 25, 9, 15),
            note: 'Morning glass',
          ),
        ],
        totalMl: 500,
        effectiveGoalMl: 2500,
        volumeUnit: 'ml',
      );
      final period = HydrationCalculator.summarizePeriod([
        daySnap,
        const HydrationDaySnapshot(
          localDateKey: '2026-12-24',
          entries: <HydrationEntryItem>[],
          totalMl: 0,
          effectiveGoalMl: 2500,
          volumeUnit: 'ml',
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardClockProvider.overrideWithValue(() => now),
            hydrationDayProvider.overrideWith((Ref ref) async => daySnap),
            hydrationPeriodSummaryProvider.overrideWith(
              (Ref ref, int days) async => period,
            ),
            hydrationReminderConfigProvider.overrideWith(
              (Ref ref) async => const HydrationReminderConfig(),
            ),
            localNotificationGatewayProvider.overrideWithValue(
              InMemoryLocalNotificationGateway(),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.dark,
            home: const Scaffold(body: HydrationScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('500 ml'), findsWidgets);
      expect(find.textContaining('2000 ml remaining'), findsOneWidget);
      expect(find.text('Quick add'), findsOneWidget);
      expect(find.textContaining('Morning glass'), findsOneWidget);

      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.text('7 days'), findsOneWidget);
      expect(find.text('30 days'), findsOneWidget);
      expect(find.text('Days w/ no data'), findsOneWidget);

      await tester.tap(find.text('Goals & Alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Daily hydration goal'), findsOneWidget);
      expect(find.text('Local hydration reminders'), findsOneWidget);
      expect(
        find.textContaining('Hydration needs vary by individual'),
        findsOneWidget,
      );
    },
  );
}
