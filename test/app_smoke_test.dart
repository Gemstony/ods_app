import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:ods_app/app.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/data/local/secure_storage.dart';
import 'package:ods_app/data/models/auth/auth_user.dart';
import 'package:ods_app/data/repositories/auth_repository.dart';
import 'package:ods_app/features/auth/presentation/screens/login_screen.dart';
import 'package:ods_app/features/auth/presentation/screens/splash_screen.dart';
import 'package:ods_app/features/owner/presentation/screens/owner_dashboard_screen.dart';
import 'package:ods_app/features/owner/presentation/screens/owner_profile_screen.dart';
import 'package:ods_app/shared/providers/app_availability_provider.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';
import 'package:ods_app/data/models/dashboard_kpis.dart';
import 'package:ods_app/data/repositories/dashboard_repository.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';
import 'package:ods_app/data/repositories/user_repository.dart';
import 'package:ods_app/data/models/finance_summary.dart';
import 'package:ods_app/data/repositories/finance_repository.dart';
import 'package:ods_app/data/models/manager_dashboard_kpis.dart';

const _testAppAvailability = AppAvailabilitySettings(
  minimumVersion: '0.1.0',
  playStoreUrl: 'https://play.google.com/store/apps/details?id=com.ods.ods_app',
  maintenanceMode: false,
);

// ─────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────

/// Boots the full app with an empty `InMemorySecureStorage`.
///
/// Without this override, `SessionNotifier.restoreSession()` calls
/// `SecureStorage.read()` — a platform channel that hangs in a widget test
/// (no handler registered). The splash's `Future.wait([restore, 1500ms])`
/// would then never resolve, and we'd never leave `/splash`.
Future<void> _pumpApp(WidgetTester tester,
    {InMemorySecureStorage? storage}) async {
  AppConfig.initialize();
  await tester.pumpWidget(
    // KeyedSubtree with a UniqueKey forces Flutter to build a fresh
    // widget tree on every pumpWidget. Without it, Riverpod's
    // ProviderScope can be reused across tests (or across consecutive
    // pumps in the same test), and asserts because the override count
    // between the two configurations differs.
    KeyedSubtree(
      key: UniqueKey(),
      child: OdsApp(
        overrides: [
          secureStorageProvider
              .overrideWithValue(storage ?? InMemorySecureStorage()),
          appAvailabilitySettingsProvider
              .overrideWith((ref) async => _testAppAvailability),
        ],
      ),
    ),
  );
}

/// Boots the app with an empty storage, waits through the splash timer,
/// and settles on the login screen. Every signed-out test starts here.
Future<void> _bootToLogin(WidgetTester tester) async {
  await _pumpApp(tester);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 1600));
  await tester.pumpAndSettle();
  expect(find.byType(LoginScreen), findsOneWidget);
}

/// Minimal fake: restores an Owner on startup without touching the network.
///
/// Only `/auth/me` is stubbed. Any other method inherited from
/// `AuthRepository` would hit the real `ApiClient` — fine here because
/// none of the smoke tests call them.
class _SignedInAuthRepository extends AuthRepository {
  @override
  Future<ApiResult<AuthUser>> me() async => const ApiSuccess<AuthUser>(
        AuthUser(
          id: 42,
          name: 'Test Owner',
          email: 'owner@test.local',
          phone: '0700000000',
          role: 'owner',
          status: 'active',
          dispatcherEnabled: false,
          permissions: ['manage_users'],
        ),
      );
}

/// Prevents the Owner dashboard's Users tab from calling the real
/// `/owner/users` endpoint during smoke tests. Returns an empty list.
class _FakeUserRepository extends UserRepository {
  _FakeUserRepository() : super(dio: Dio());

  @override
  Future<ApiResult<List<AuthUser>>> list({
    String? role,
    String? status,
    int? branchId,
    String? search,
    int? perPage,
    int page = 1,
  }) async =>
      const ApiSuccess<List<AuthUser>>([]);
}

class _FakeFinanceRepository extends FinanceRepository {
  _FakeFinanceRepository() : super(dio: Dio());

  @override
  Future<ApiResult<FinanceSummary>> getSummary() async =>
      ApiSuccess(FinanceSummary.empty());
}

/// Minimal fake: returns an empty `DashboardKpis` immediately, so the
/// signed-in Owner's dashboard doesn't attempt a real network call.
class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(dio: Dio());

  @override
  Future<ApiResult<DashboardKpis>> getKpis() async =>
      ApiSuccess(DashboardKpis.empty());

  @override
  Future<ApiResult<ManagerDashboardKpis>> getManagerKpis() async =>
      ApiSuccess(ManagerDashboardKpis.empty());
}

/// Boots the app with pre-populated tokens and a fake `/me`, so the
/// splash's session-restore path succeeds and lands on the Owner dashboard.
Future<void> _bootToSignedInOwner(WidgetTester tester) async {
  AppConfig.initialize();

  final storage = InMemorySecureStorage();
  await storage.write('ods.auth.access_token', 'fake-access');
  await storage.write('ods.auth.refresh_token', 'fake-refresh');

  await tester.pumpWidget(
    // Same KeyedSubtree pattern as _pumpApp — guarantees a fresh tree
    // and a fresh ProviderScope, so the override count change from
    // 2 (signed-out tests) to 6 (this helper) doesn't trip Riverpod's
    // "can't change number of overrides" assertion.
    KeyedSubtree(
      key: UniqueKey(),
      child: OdsApp(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
          appAvailabilitySettingsProvider
              .overrideWith((ref) async => _testAppAvailability),
          authRepositoryProvider.overrideWithValue(_SignedInAuthRepository()),
          dashboardRepositoryProvider
              .overrideWithValue(_FakeDashboardRepository()),
          userRepositoryProvider.overrideWithValue(_FakeUserRepository()),
          financeRepositoryProvider.overrideWithValue(_FakeFinanceRepository()),
        ],
      ),
    ),
  );

  await tester.pump();
  await tester.pump(const Duration(milliseconds: 1600));
  await tester.pumpAndSettle();
  expect(find.byType(OwnerDashboardScreen), findsOneWidget);
}
// ─────────────────────────────────────────────────────────────────────
// Tests
// ─────────────────────────────────────────────────────────────────────

void main() {
  // ─── Splash ──────────────────────────────────────────────────────
  testWidgets('splash renders brand and auto-routes to login', (tester) async {
    await _pumpApp(tester);
    await tester.pump();

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Huduma Bila Umbali'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Karibu ODS'), findsOneWidget);
    expect(find.byType(SplashScreen), findsNothing);
  });

  // ─── Login screen renders without dev artifacts ──────────────────
  testWidgets('login screen renders the auth form', (tester) async {
    await _bootToLogin(tester);

    expect(find.widgetWithText(ElevatedButton, 'Ingia'), findsOneWidget);
    expect(find.text('Umesahau nenosiri?'), findsOneWidget);

    // Dev-only artifacts removed in 3.3 must not reappear.
    expect(find.text('Test API connection'), findsNothing);
    expect(find.text('Dev shortcuts'), findsNothing);
    expect(find.widgetWithText(ActionChip, 'Owner'), findsNothing);
  });

  // ─── Theme ───────────────────────────────────────────────────────
  testWidgets('ODS theme is applied after routing', (tester) async {
    await _bootToLogin(tester);

    final ctx = tester.element(find.byType(LoginScreen));
    expect(Theme.of(ctx).useMaterial3, isTrue);
  });

  // ─── Unknown route — signed out ──────────────────────────────────
  testWidgets(
      'unknown route while signed out redirects to login (not errorBuilder)',
      (tester) async {
    await _bootToLogin(tester);

    // Post-3.4: the auth gate intercepts unknown routes for signed-out
    // users and redirects to /login before the router's route table is
    // even consulted. errorBuilder is only reachable for signed-in users
    // who hit a bad path — see the sibling test below.
    final goRouter = GoRouter.of(tester.element(find.byType(LoginScreen)));
    goRouter.go('/this-route-does-not-exist');
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Ukurasa haukupatikana'), findsNothing);
  });

  // ─── Unknown route — signed in ───────────────────────────────────
  testWidgets('unknown route while signed in falls through to errorBuilder',
      (tester) async {
    await _bootToSignedInOwner(tester);

    // Signed-in users can reach errorBuilder because the redirect returns
    // null for non-login paths (see AppRouter.resolveRedirect).
    final goRouter = GoRouter.of(
      tester.element(find.byType(OwnerDashboardScreen)),
    );
    goRouter.go('/this-route-does-not-exist');
    await tester.pumpAndSettle();

    expect(find.text('Ukurasa haukupatikana'), findsOneWidget);
    expect(find.textContaining('this-route-does-not-exist'), findsOneWidget);
  });

  testWidgets('language changes in place and survives a fresh app tree',
      (tester) async {
    final storage = InMemorySecureStorage();
    await _pumpApp(tester, storage: storage);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    await tester.enterText(
        find.byType(TextFormField).first, 'tester@example.com');
    await tester.tap(find.byTooltip('Lugha'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to ODS'), findsOneWidget);
    expect(find.text('tester@example.com'), findsOneWidget);

    await _pumpApp(tester, storage: storage);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to ODS'), findsOneWidget);
    await tester.tap(find.byTooltip('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kiswahili'));
    await tester.pumpAndSettle();
    expect(find.text('Karibu ODS'), findsOneWidget);
  });

  testWidgets('invalid saved language falls back to Kiswahili', (tester) async {
    final storage = InMemorySecureStorage();
    await storage.write('ods_language', 'fr');
    await _pumpApp(tester, storage: storage);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Karibu ODS'), findsOneWidget);
  });

  testWidgets(
      'changing language in profile also updates the dashboard underneath',
      (tester) async {
    await _bootToSignedInOwner(tester);
    final context = tester.element(find.byType(OwnerDashboardScreen));
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => const OwnerProfileScreen(),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Wasifu wangu'), findsOneWidget);
    final selector = find.byTooltip('Lugha');
    await tester.scrollUntilVisible(selector, 250,
        scrollable: find.byType(Scrollable).last);
    await tester.tap(selector);
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('My profile'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Test Owner'), -250,
        scrollable: find.byType(Scrollable).last);
    expect(find.text('Test Owner'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Branches'), findsWidgets);
    expect(find.byType(OwnerDashboardScreen), findsOneWidget);
  });
}
