import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/branch.dart';
import 'package:ods_app/data/models/manager_delivery_pricing.dart';
import 'package:ods_app/data/models/setting.dart';
import 'package:ods_app/data/repositories/branch_repository.dart';
import 'package:ods_app/data/repositories/manager_settings_repository.dart';
import 'package:ods_app/features/manager/presentation/screens/manager_settings_tab.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';

void _useLargeViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Branch _branch({Map<String, dynamic>? operatingHours}) => Branch(
      id: 5,
      name: 'Kariakoo Branch',
      code: 'KRK-01',
      address: '123 Kariakoo',
      latitude: -6.79,
      longitude: 39.20,
      operatingHours: operatingHours,
      status: BranchStatus.active,
    );

Map<String, List<Setting>> _settings() => {
      'batching': [
        _setting('batching.enabled', true, 'batching'),
        _setting('batching.window_minutes', 10, 'batching'),
        _setting('batching.early_closure_minutes', 5, 'batching'),
        _setting('batching.max_batch_size', 10, 'batching'),
      ],
      'location': [
        _setting('location.pickup_radius_km', 5.0, 'location'),
        _setting('location.location_freshness_minutes', 10, 'location'),
        _setting('location.assignment_timeout_minutes', 5, 'location'),
      ],
    };

Setting _setting(String key, dynamic value, String category) => Setting(
      id: 0,
      key: key,
      value: value,
      category: category,
      isPublic: false,
    );

const _pricing = ManagerDeliveryPricing(
  localRatePerKm: 500,
  localMinimumFee: 1000,
  localRoundingIncrement: 500,
  regionalBaseFee: 3000,
  regionalMinimumFee: 2500,
  regionalRoundingIncrement: 500,
);

class _FakeManagerSettingsRepository extends ManagerSettingsRepository {
  _FakeManagerSettingsRepository() : super(dio: Dio());

  List<MapEntry<String, dynamic>>? savedSettings;

  @override
  Future<ApiResult<Map<String, List<Setting>>>>
      listOperationalSettings() async {
    return ApiSuccess(_settings());
  }

  @override
  Future<ApiResult<List<Setting>>> updateOperationalSettings(
    List<MapEntry<String, dynamic>> updates,
  ) async {
    savedSettings = updates;
    return const ApiSuccess<List<Setting>>([]);
  }

  @override
  Future<ApiResult<ManagerDeliveryPricing>> getDeliveryPricing() async {
    return const ApiSuccess<ManagerDeliveryPricing>(_pricing);
  }

  @override
  Future<ApiResult<ManagerDeliveryPricing>> updateDeliveryPricing(
    ManagerDeliveryPricing pricing,
  ) async {
    return ApiSuccess(pricing);
  }
}

class _FakeBranchRepository extends BranchRepository {
  _FakeBranchRepository() : super(dio: Dio());

  Map<String, dynamic>? savedHours;

  @override
  Future<ApiResult<Branch>> getMyBranch() async =>
      ApiSuccess(_branch(operatingHours: savedHours));

  @override
  Future<ApiResult<Branch>> updateMyBranch({
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    Map<String, dynamic>? operatingHours,
  }) async {
    savedHours = operatingHours;
    return ApiSuccess(_branch(operatingHours: operatingHours));
  }
}

Widget _wrap({
  required _FakeBranchRepository branchRepository,
  required _FakeManagerSettingsRepository settingsRepository,
}) =>
    ProviderScope(
      overrides: [
        branchRepositoryProvider.overrideWithValue(branchRepository),
        managerSettingsRepositoryProvider.overrideWithValue(settingsRepository),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(body: ManagerSettingsTab()),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  testWidgets('renders manager access links and operational settings',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      branchRepository: _FakeBranchRepository(),
      settingsRepository: _FakeManagerSettingsRepository(),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Staff'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Office active days and hours'), findsOneWidget);
    expect(find.text('Batching'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Delivery pricing'), findsOneWidget);
    expect(find.text('Local delivery'), findsOneWidget);
    expect(find.text('Regional delivery'), findsOneWidget);
    expect(find.text('ODS fee base'), findsOneWidget);
    expect(
      find.textContaining('defaults to TZS 2,000'),
      findsOneWidget,
    );
  });

  testWidgets('saves selected office hours to the manager branch',
      (tester) async {
    _useLargeViewport(tester);
    final branchRepository = _FakeBranchRepository();
    await tester.pumpWidget(_wrap(
      branchRepository: branchRepository,
      settingsRepository: _FakeManagerSettingsRepository(),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save office hours'));
    await tester.pumpAndSettle();

    expect(branchRepository.savedHours?['monday'], {
      'active': true,
      'open': '09:00',
      'close': '17:00',
    });
  });

  testWidgets('saves batching settings separately from location settings',
      (tester) async {
    _useLargeViewport(tester);
    final settingsRepository = _FakeManagerSettingsRepository();
    await tester.pumpWidget(_wrap(
      branchRepository: _FakeBranchRepository(),
      settingsRepository: settingsRepository,
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save batching'));
    await tester.pumpAndSettle();

    expect(
      settingsRepository.savedSettings!.map((entry) => entry.key).toList(),
      [
        'batching.enabled',
        'batching.window_minutes',
        'batching.early_closure_minutes',
        'batching.max_batch_size',
      ],
    );
  });
}
