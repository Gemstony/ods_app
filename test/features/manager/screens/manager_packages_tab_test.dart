import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/errors/failure.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/rider_assignment_option.dart';
import 'package:ods_app/data/repositories/delivery_repository.dart';
import 'package:ods_app/data/repositories/staff_repository.dart';
import 'package:ods_app/data/models/verification_issue_result.dart';
import 'package:ods_app/features/manager/presentation/screens/manager_packages_tab.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';
import 'package:ods_app/widgets/widgets.dart';

void _useLargeViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Delivery _pkg({
  int id = 1,
  String trackingId = 'ODS-1',
  int? hours = 2,
  DeliveryStatus status = DeliveryStatus.paid,
  String? distributorName,
  int? riderId,
  String? riderName,
  DateTime? acceptedAt,
}) =>
    Delivery(
      id: id,
      trackingId: trackingId,
      distributorId: 42,
      serviceType: ServiceType.receive,
      status: status,
      rawStatus: status.name,
      discountAmount: 0,
      currency: 'TZS',
      totalAmount: 2000,
      distributorName: distributorName,
      destinationAddress: 'Upanga',
      riderId: riderId,
      riderName: riderName,
      acceptedAt: acceptedAt,
      createdAt: DateTime(2026, 11, 4, 10, 0),
      hoursAtBranch: hours,
    );

class _FakeRepo extends DeliveryRepository {
  _FakeRepo(this._result) : super(dio: Dio());
  final ApiResult<List<Delivery>> _result;
  int assignmentCallCount = 0;
  int? assignedPackageId;
  int? assignedRiderId;

  @override
  Future<ApiResult<List<Delivery>>> listAtBranch() async => _result;

  @override
  Future<ApiResult<List<Delivery>>> listForBranch({
    List<DeliveryStatus>? statuses,
    ServiceType? serviceType,
    int? perPage,
    int page = 1,
  }) async =>
      _result;

  @override
  Future<ApiResult<Delivery>> getForBranch(int id) async =>
      ApiSuccess(_pkg(id: id));

  @override
  Future<ApiResult<ManagerVerificationCodeSnapshot>> getManagerVerificationCode(
          int id) async =>
      const ApiSuccess(ManagerVerificationCodeSnapshot(
        hasCode: false,
        requiresReplacement: false,
        managerCode: null,
      ));

  @override
  Future<ApiResult<Delivery>> assignManagerPackageToRider(
    int deliveryId,
    int riderId,
  ) async {
    assignmentCallCount++;
    assignedPackageId = deliveryId;
    assignedRiderId = riderId;
    return ApiSuccess(_pkg(
      id: deliveryId,
      status: DeliveryStatus.assigned,
      riderId: riderId,
    ));
  }
}

class _FakeStaffRepo extends StaffRepository {
  _FakeStaffRepo(this.riders) : super(dio: Dio());
  final List<RiderAssignmentOption> riders;

  @override
  Future<ApiResult<List<RiderAssignmentOption>>> listAvailableRiders() async =>
      ApiSuccess(riders);
}

class _PendingRepo extends DeliveryRepository {
  _PendingRepo() : super(dio: Dio());
  final _completer = Completer<ApiResult<List<Delivery>>>();

  @override
  Future<ApiResult<List<Delivery>>> listAtBranch() => _completer.future;
}

RiderAssignmentOption _rider({
  int id = 9,
  String name = 'Available Rider',
}) =>
    RiderAssignmentOption(
      id: id,
      name: name,
      phone: '255700000000',
    );

Widget _wrap(
  DeliveryRepository repo, {
  StaffRepository? staffRepo,
}) =>
    ProviderScope(
      overrides: [
        deliveryRepositoryProvider.overrideWithValue(repo),
        if (staffRepo != null)
          staffRepositoryProvider.overrideWithValue(staffRepo),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(body: ManagerPackagesTab()),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  testWidgets('shows loading state', (tester) async {
    await tester.pumpWidget(_wrap(_PendingRepo()));
    await tester.pump();
    expect(find.byType(LoadingView), findsOneWidget);
  });

  testWidgets('shows empty state when no packages', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(
      _wrap(_FakeRepo(const ApiSuccess<List<Delivery>>([]))),
    );
    await tester.pumpAndSettle();

    expect(find.text('No packages at branch'), findsOneWidget);
  });

  testWidgets('renders summary banner with counts', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-F1', hours: 1),
      _pkg(id: 2, trackingId: 'ODS-A1', hours: 12),
      _pkg(id: 3, trackingId: 'ODS-S1', hours: 30),
    ]))));
    await tester.pumpAndSettle();

    expect(find.text('3 packages at branch'), findsOneWidget);
    expect(find.textContaining('1 Fresh'), findsOneWidget);
    expect(find.textContaining('1 Aging'), findsOneWidget);
    expect(find.textContaining('1 Stale'), findsOneWidget);
  });

  testWidgets('renders package cards with aging chips', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-F', hours: 2),
      _pkg(id: 2, trackingId: 'ODS-S', hours: 30),
    ]))));
    await tester.pumpAndSettle();

    expect(find.text('ODS-F'), findsOneWidget);
    expect(find.text('ODS-S'), findsOneWidget);
    expect(find.text('2h at branch'), findsOneWidget);
    expect(find.text('1d at branch'), findsOneWidget);
  });

  testWidgets('shows the distributor name on each manager package card',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(
        id: 1,
        trackingId: 'ODS-FROM-ASHA',
        distributorName: 'Asha Distributor',
      ),
    ]))));
    await tester.pumpAndSettle();

    expect(find.text('Asha Distributor'), findsOneWidget);
  });

  testWidgets('stale chip shows warning icon', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-STALE', hours: 30),
    ]))));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });

  testWidgets('shows error state with retry', (tester) async {
    await tester.pumpWidget(
      _wrap(_FakeRepo(const ApiFailure<List<Delivery>>(
        Failure(type: FailureType.network, message: 'Offline'),
      ))),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ErrorView), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('fresh filter chip filters list', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-FRESH', hours: 2),
      _pkg(id: 2, trackingId: 'ODS-STALE', hours: 30),
    ]))));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fresh'));
    await tester.pumpAndSettle();

    expect(find.text('ODS-FRESH'), findsOneWidget);
    expect(find.text('ODS-STALE'), findsNothing);
  });

  testWidgets('stale filter chip filters list', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-FRESH', hours: 2),
      _pkg(id: 2, trackingId: 'ODS-STALE', hours: 30),
    ]))));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Stale'));
    await tester.pumpAndSettle();

    expect(find.text('ODS-FRESH'), findsNothing);
    expect(find.text('ODS-STALE'), findsOneWidget);
  });

  testWidgets('manager assigns an unassigned package to a selected rider',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeRepo(ApiSuccess([
      _pkg(id: 14, status: DeliveryStatus.batched),
    ]));

    await tester.pumpWidget(_wrap(
      repo,
      staffRepo: _FakeStaffRepo([_rider(id: 9)]),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Assign rider'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('rider-option-9')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Assign package'));
    await tester.pumpAndSettle();

    expect(repo.assignmentCallCount, 1);
    expect(repo.assignedPackageId, 14);
    expect(repo.assignedRiderId, 9);
    expect(
      find.text(
        'Assigned to Available Rider. The rider can accept it from Tasks.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('manager can change rider while assignment is unaccepted',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeRepo(ApiSuccess([
      _pkg(
        id: 15,
        status: DeliveryStatus.assigned,
        riderId: 3,
        riderName: 'Original Rider',
      ),
    ]));

    await tester.pumpWidget(_wrap(
      repo,
      staffRepo: _FakeStaffRepo([_rider(id: 9, name: 'Replacement Rider')]),
    ));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Assigned to Original Rider'),
      findsOneWidget,
    );
    await tester.tap(find.text('Change rider'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('rider-option-9')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Change assignment'));
    await tester.pumpAndSettle();

    expect(repo.assignmentCallCount, 1);
    expect(repo.assignedPackageId, 15);
    expect(repo.assignedRiderId, 9);
  });

  testWidgets('accepted package has no assign or change-rider action',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(
        id: 16,
        status: DeliveryStatus.accepted,
        riderId: 3,
        acceptedAt: DateTime(2026, 11, 4, 11),
      ),
    ]))));
    await tester.pumpAndSettle();

    expect(find.text('Assign rider'), findsNothing);
    expect(find.text('Change rider'), findsNothing);
  });

  testWidgets('tapping a package card opens delivery detail', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(_FakeRepo(ApiSuccess([
      _pkg(id: 1, trackingId: 'ODS-PKG-1', hours: 2),
    ]))));
    await tester.pumpAndSettle();

    await tester.tap(find.text('ODS-PKG-1'));

    // Explicit pumps — same pattern as 6.4 fixup: RefreshIndicator on
    // the pushed screen can keep pumpAndSettle spinning.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('ODS-PKG-1'), findsWidgets);
  });
}
