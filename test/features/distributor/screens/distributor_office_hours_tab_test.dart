import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/branch.dart';
import 'package:ods_app/data/repositories/branch_repository.dart';
import 'package:ods_app/features/distributor/presentation/screens/distributor_office_hours_tab.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';

class _FakeBranchRepository extends BranchRepository {
  _FakeBranchRepository(this.branches) : super(dio: Dio());

  final List<Branch> branches;

  @override
  Future<ApiResult<List<Branch>>> listAvailableForPickup() async =>
      ApiSuccess(branches);
}

Branch _branch() => const Branch(
      id: 5,
      name: 'Kariakoo Branch',
      code: 'KRK-01',
      address: '123 Kariakoo',
      latitude: -6.79,
      longitude: 39.20,
      operatingHours: {
        'monday': {'active': true, 'open': '09:00', 'close': '17:00'},
        'tuesday': {'active': true, 'open': '09:00', 'close': '17:00'},
        'sunday': {'active': false, 'open': '09:00', 'close': '17:00'},
      },
      status: BranchStatus.active,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  testWidgets('shows the weekly timetable for each active branch',
      (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          branchRepositoryProvider.overrideWithValue(
            _FakeBranchRepository([_branch()]),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: DistributorOfficeHoursTab()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Office hours'), findsOneWidget);
    expect(find.text('Kariakoo Branch'), findsOneWidget);
    expect(find.text('Monday'), findsOneWidget);
    expect(find.text('Tuesday'), findsOneWidget);
    expect(find.text('Sunday'), findsOneWidget);
    expect(find.text('09:00 - 17:00'), findsNWidgets(2));
    expect(find.text('Closed'), findsNWidgets(5));
    expect(find.textContaining('Tanzania local time'), findsOneWidget);
  });
}
