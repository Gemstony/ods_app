import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'core/config/app_config.dart';
import 'core/network/api_client.dart';
import 'core/routing/app_router.dart';
import 'core/routing/role_guard.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/shared/presentation/widgets/app_availability_gate.dart';
import 'shared/providers/app_availability_provider.dart';
import 'shared/providers/auth_provider.dart';
import 'shared/providers/theme_provider.dart';
import 'shared/providers/locale_provider.dart';
import 'l10n/app_localizations.dart';

class OdsApp extends StatelessWidget {
  /// Optional Riverpod overrides. Tests inject `secureStorageProvider` /
  /// `authRepositoryProvider` here to control the session-restore path
  /// without touching production code.
  final List<Override> overrides;

  const OdsApp({super.key, this.overrides = const []});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      overrides: overrides,
      child: const _OdsAppRoot(),
    );
  }
}

class _OdsAppRoot extends ConsumerStatefulWidget {
  const _OdsAppRoot();

  @override
  ConsumerState<_OdsAppRoot> createState() => _OdsAppRootState();
}

class _OdsAppRootState extends ConsumerState<_OdsAppRoot>
    with WidgetsBindingObserver {
  late final _SessionRefreshNotifier _refreshNotifier;
  late final RouterConfig<Object> _router;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final container = ProviderScope.containerOf(context, listen: false);

    RoleGuard.roleProvider =
        () => container.read(sessionProvider).valueOrNull?.role;
    RoleGuard.isRestoringProvider =
        () => container.read(sessionProvider).isLoading;

    final tokenService = container.read(tokenServiceProvider);
    ApiClient.instance.initialize(
      tokenService: tokenService,
      onSessionExpired: () async {
        await container.read(sessionProvider.notifier).handleSessionExpired();
      },
      onAppAccessBlocked: () {
        container.invalidate(appAvailabilitySettingsProvider);
      },
    );

    _refreshNotifier = _SessionRefreshNotifier(container);
    _router = AppRouter.build(refreshListenable: _refreshNotifier);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshNotifier.dispose();
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(appAvailabilitySettingsProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    Intl.defaultLocale = locale.languageCode;
    final lightTheme = AppTheme.light;
    final darkTheme = AppTheme.dark;
    final effectiveBrightness = switch (themeMode) {
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.system =>
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
    };
    AppColors.setBrightness(effectiveBrightness);

    return MaterialApp.router(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      routerConfig: _router,
      builder: (context, child) => AppAvailabilityGate(
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

class _SessionRefreshNotifier extends ChangeNotifier {
  _SessionRefreshNotifier(ProviderContainer container) {
    _subscription = container.listen(
      sessionProvider,
      (_, __) => notifyListeners(),
      fireImmediately: false,
    );
  }

  late final ProviderSubscription _subscription;

  @override
  void dispose() {
    _subscription.close();
    super.dispose();
  }
}
