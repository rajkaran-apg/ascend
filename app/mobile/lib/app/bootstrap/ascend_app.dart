import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget wiring Riverpod, GoRouter, light/dark themes, and background
/// locking for PIN-protected local profiles.
class AscendApp extends ConsumerStatefulWidget {
  const AscendApp({super.key});

  @override
  ConsumerState<AscendApp> createState() => _AscendAppState();
}

class _AscendAppState extends ConsumerState<AscendApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      ref.read(profileSessionProvider.notifier).lockIfProtected();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
