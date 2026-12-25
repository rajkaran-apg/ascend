import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/bootstrap/ascend_app.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _ReadyStartupNotifier extends DatabaseStartupStateNotifier {
  @override
  DatabaseInitResult? build() => const DatabaseInitSuccess(
    DatabaseHealthStatus(
      schemaVersion: 1,
      sqliteVersion: '3.54.1',
      cipher: 'chacha20',
      mcVersion: '2.8.0',
      fts5Available: true,
      foreignKeyViolations: 0,
    ),
  );
}

void main() {
  testWidgets(
    'Initial route resolves to foundation and handles unknown route',
    (WidgetTester tester) async {
      final container = ProviderContainer(
        overrides: [
          databaseStartupStateProvider.overrideWith(_ReadyStartupNotifier.new),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      final GoRouter router = container.read(appRouterProvider);
      expect(
        router.routeInformationProvider.value.uri.path,
        AppRoutes.foundation,
      );
      expect(
        find.text('Application initialization successful.'),
        findsOneWidget,
      );

      router.go('/does-not-exist');
      await tester.pumpAndSettle();

      expect(find.text('Page not found'), findsOneWidget);
      expect(find.text('Return to ASCEND'), findsOneWidget);

      await tester.tap(find.text('Return to ASCEND'));
      await tester.pumpAndSettle();

      expect(
        find.text('Application initialization successful.'),
        findsOneWidget,
      );
    },
  );
}
