import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/data/local/secure_storage.dart';
import 'package:ods_app/data/models/auth/auth_tokens.dart';
import 'package:ods_app/data/models/auth/auth_user.dart';
import 'package:ods_app/data/repositories/auth_repository.dart';
import 'package:ods_app/core/network/token_service.dart';
import 'package:ods_app/features/shared/presentation/screens/app_update_required_screen.dart';
import 'package:ods_app/features/shared/presentation/screens/maintenance_screen.dart';
import 'package:ods_app/features/shared/presentation/widgets/app_availability_gate.dart';
import 'package:ods_app/shared/providers/app_availability_provider.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';

class _FakeSessionNotifier extends SessionNotifier {
  _FakeSessionNotifier(Session? session)
      : super(
          tokenService: TokenService(storage: InMemorySecureStorage()),
          authRepository: AuthRepository(dio: Dio()),
        ) {
    state = AsyncValue.data(session);
  }
}

AuthUser _user(String role) => AuthUser(
      id: 7,
      name: 'App Test User',
      email: 'user@ods.test',
      phone: '0712345678',
      role: role,
      status: 'active',
      dispatcherEnabled: false,
      permissions: const [],
    );

Session _session(String role) => Session(
      user: _user(role),
      tokens: const AuthTokens(
        accessToken: 'access',
        refreshToken: 'refresh',
        tokenType: 'bearer',
        expiresIn: 3600,
      ),
    );

Future<void> _pumpGate(
  WidgetTester tester, {
  required AppAvailabilitySettings settings,
  Session? session,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionProvider.overrideWith((ref) => _FakeSessionNotifier(session)),
        appAvailabilitySettingsProvider.overrideWith((ref) async => settings),
      ],
      child: const MaterialApp(
        home: AppAvailabilityGate(
          child: Scaffold(body: Text('Application content')),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  const maintenanceSettings = AppAvailabilitySettings(
    minimumVersion: '0.1.0',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.ods.ods_app',
    maintenanceMode: true,
  );

  testWidgets('maintenance screen offers owner sign-in', (tester) async {
    await _pumpGate(tester, settings: maintenanceSettings);

    expect(find.byType(MaintenanceScreen), findsOneWidget);
    expect(
      find.widgetWithText(TextButton, 'Owner sign in'),
      findsOneWidget,
    );
    expect(find.text('Application content'), findsNothing);

    await tester.tap(find.text('Owner sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Application content'), findsOneWidget);
  });

  testWidgets('outdated clients see a required-update screen', (tester) async {
    await _pumpGate(
      tester,
      settings: const AppAvailabilitySettings(
        minimumVersion: '0.2.0',
        playStoreUrl:
            'https://play.google.com/store/apps/details?id=com.ods.ods_app',
        maintenanceMode: false,
      ),
    );

    expect(find.byType(AppUpdateRequiredScreen), findsOneWidget);
    expect(find.text('Install version 0.2.0 or later to continue using ODS.'),
        findsOneWidget);
    expect(find.text('Update on Google Play'), findsOneWidget);
    expect(
      find.widgetWithText(TextButton, 'Owner sign in'),
      findsOneWidget,
    );
  });

  testWidgets('owners bypass maintenance and version gates', (tester) async {
    await _pumpGate(
      tester,
      settings: maintenanceSettings,
      session: _session('owner'),
    );

    expect(find.text('Application content'), findsOneWidget);
    expect(find.byType(MaintenanceScreen), findsNothing);
  });
}
