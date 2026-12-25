import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget wiring Riverpod, GoRouter, active-profile theme/locale
/// restoration, lifecycle observation, and background auto-locking for
/// PIN-protected local profiles.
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
    ref.read(appLifecycleStateProvider.notifier).update(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached) {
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
    final config = ref.watch(appConfigProvider);
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);
    final locale = ref.watch(appLocaleProvider);

    return MaterialApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: [
        for (final code in config.supportedLocaleCodes) Locale(code),
      ],
      routerConfig: router,
    );
  }
}
