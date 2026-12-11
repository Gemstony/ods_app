import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/errors/failure.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/auth/auth_user.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/delivery_item.dart';
import 'package:ods_app/data/models/dispatcher_ticket.dart';
import 'package:ods_app/data/repositories/delivery_repository.dart';
import 'package:ods_app/features/manager/presentation/screens/manager_regional_tab.dart';
import 'package:ods_app/features/receiver/presentation/providers/receiver_regional_providers.dart';
import 'package:ods_app/features/receiver/presentation/screens/receiver_regional_tab.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';
import 'package:ods_app/widgets/widgets.dart';

void _useLargeViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

AuthUser _dispatcherUser({bool enabled = true}) {
  return AuthUser(
    id: 42,
    name: 'Test Receiver',
    email: 'r@ods.test',
    phone: '0712345678',
    role: 'receiver',
    status: 'active',
    dispatcherEnabled: enabled,
    permissions: const [],
  );
}

AuthUser _managerUser() {
  return const AuthUser(
    id: 24,
    name: 'Test Manager',
    email: 'manager@ods.test',
    phone: '0712345678',
    role: 'manager',
    status: 'active',
    branchId: 7,
    dispatcherEnabled: false,
    permissions: [],
  );
}

DispatcherTicket _ticket({
  int id = 100,
  int deliveryId = 7,
  String providerName = 'Kilimanjaro Express',
  String providerType = 'bus',
  String? ticketNumber = 'TKT-1234',
  String routeFrom = 'Dar es Salaam',
  String routeTo = 'Arusha',
  double transportFare = 3500,
  String? notes,
  String? dispatcherName,
}) {
  return DispatcherTicket(
    id: id,
    deliveryId: deliveryId,
    dispatcherId: 42,
    providerName: providerName,
    providerType: providerType,
    ticketNumber: ticketNumber,
    routeFrom: routeFrom,
    routeTo: routeTo,
    transportFare: transportFare,
    currency: 'TZS',
    issuedAt: DateTime.now(),
    notes: notes,
    dispatcherName: dispatcherName,
  );
}

Delivery _regional({
  int id = 1,
  String trackingId = 'ODS-REG-1',
  DeliveryStatus status = DeliveryStatus.batched,
  String? recipientName,
  String? recipientPhone,
  String? distributorName,
  String? distributorPhone,
  String? region,
  String? district,
  String? busStop,
  double? busFare,
  DispatcherTicket? ticket,
  List<DeliveryItem>? items,
  String? notes,
}) {
  return Delivery(
    id: id,
    trackingId: trackingId,
    distributorId: 42,
    serviceType: ServiceType.regional,
    status: status,
    rawStatus: status.name,
    discountAmount: 0,
    currency: 'TZS',
    totalAmount: 5000,
    distributorName: distributorName,
    distributorPhone: distributorPhone,
    recipientName: recipientName,
    recipientPhone: recipientPhone,
    destinationRegion: region,
    destinationDistrict: district,
    destinationBusStop: busStop,
    busCargoFare: busFare,
    dispatcherTicket: ticket,
    items: items,
    notes: notes,
    createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
  );
}

class _FakeDeliveryRepo extends DeliveryRepository {
  _FakeDeliveryRepo({
    this.listResult,
    this.listCompleter,
    this.assignResult,
    this.dispatchResult,
    this.confirmArrivalResult,
  }) : super(dio: Dio());

  final ApiResult<List<Delivery>>? listResult;
  final Completer<ApiResult<List<Delivery>>>? listCompleter;
  final ApiResult<Delivery>? assignResult;
  final ApiResult<Delivery>? dispatchResult;
  final ApiResult<Delivery>? confirmArrivalResult;

  int listCallCount = 0;
  int assignCallCount = 0;
  int dispatchCallCount = 0;
  int confirmArrivalCallCount = 0;
  int? lastAssignedId;
  int? lastDispatchedId;
  String? lastTicketNumber;
  String? lastRouteFrom;
  int? lastConfirmedArrivalId;

  @override
  Future<ApiResult<List<Delivery>>> listReceiverRegional({
    List<DeliveryStatus>? statuses,
    int? perPage,
  }) {
    listCallCount++;
    if (listCompleter != null) return listCompleter!.future;
    return Future.value(
      listResult ?? const ApiSuccess<List<Delivery>>([]),
    );
  }

  @override
  Future<ApiResult<Delivery>> assignRegionalDispatcher(int id) async {
    assignCallCount++;
    lastAssignedId = id;
    if (assignResult == null) {
      throw StateError('assignResult not stubbed');
    }
    return assignResult!;
  }

  @override
  Future<ApiResult<Delivery>> dispatchRegionalProvider(
    int id, {
    required String providerName,
    required String providerType,
    String? ticketNumber,
    required String routeFrom,
    required String routeTo,
    double? transportFare,
    String? notes,
  }) async {
    dispatchCallCount++;
    lastDispatchedId = id;
    lastTicketNumber = ticketNumber;
    lastRouteFrom = routeFrom;
    if (dispatchResult == null) {
      throw StateError('dispatchResult not stubbed');
    }
    return dispatchResult!;
  }

  @override
  Future<ApiResult<Delivery>> confirmRegionalArrival(int id) async {
    confirmArrivalCallCount++;
    lastConfirmedArrivalId = id;
    if (confirmArrivalResult == null) {
      throw StateError('confirmArrivalResult not stubbed');
    }
    return confirmArrivalResult!;
  }
}

Widget _wrap({
  required DeliveryRepository repo,
  AuthUser? user,
}) {
  return ProviderScope(
    overrides: [
      deliveryRepositoryProvider.overrideWithValue(repo),
      currentUserProvider.overrideWithValue(user ?? _dispatcherUser()),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      home: const Scaffold(body: ReceiverRegionalTab()),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  // ─── Dispatcher gate ────────────────────────────────────
  testWidgets('shows gate message for non-dispatcher receiver', (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: const ApiSuccess<List<Delivery>>([]),
    );

    await tester.pumpWidget(_wrap(
      repo: repo,
      user: _dispatcherUser(enabled: false),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Dispatcher access required'), findsOneWidget);
    expect(repo.listCallCount, 0);
  });

  // ─── Loading / error ────────────────────────────────────
  testWidgets('shows loading state', (tester) async {
    final completer = Completer<ApiResult<List<Delivery>>>();
    final repo = _FakeDeliveryRepo(listCompleter: completer);

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pump();

    expect(find.byType(LoadingView), findsOneWidget);
  });

  testWidgets('shows error state with retry', (tester) async {
    final repo = _FakeDeliveryRepo(
      listResult: const ApiFailure(
        Failure(type: FailureType.network, message: 'Offline'),
      ),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.byType(ErrorView), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  // ─── Empty states ───────────────────────────────────────
  testWidgets('shows no-regional empty state when list is empty',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: const ApiSuccess<List<Delivery>>([]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('No regional deliveries'), findsOneWidget);
  });

  testWidgets('filter chip narrows the list', (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(
            id: 1, trackingId: 'ODS-BATCH', status: DeliveryStatus.batched),
        _regional(
            id: 2, trackingId: 'ODS-ASSIGN', status: DeliveryStatus.assigned),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('ODS-BATCH'), findsOneWidget);
    expect(find.text('ODS-ASSIGN'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Batched'));
    await tester.pumpAndSettle();

    expect(find.text('ODS-BATCH'), findsOneWidget);
    expect(find.text('ODS-ASSIGN'), findsNothing);
  });

  // ─── CTA visibility ─────────────────────────────────────
  testWidgets('batched shows "Assign to me" CTA, not dispatch', (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, status: DeliveryStatus.batched),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('Assign to me'), findsOneWidget);
    expect(find.text('Dispatch via provider'), findsNothing);
    expect(find.text('Confirm arrival'), findsNothing);
  });

  testWidgets('assigned shows "Dispatch via provider" CTA, not assign',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, status: DeliveryStatus.assigned),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('Dispatch via provider'), findsOneWidget);
    expect(find.text('Assign to me'), findsNothing);
    expect(find.text('Confirm arrival'), findsNothing);
  });

  testWidgets('dispatched shows ticket block and Confirm arrival CTA',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(
          id: 1,
          status: DeliveryStatus.dispatched,
          ticket: _ticket(),
        ),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(find.textContaining('TKT-1234'), findsWidgets);
    expect(find.textContaining('Kilimanjaro Express'), findsOneWidget);
    expect(find.textContaining('Dar es Salaam → Arusha'), findsOneWidget);
    expect(find.text('Assign to me'), findsNothing);
    expect(find.text('Dispatch via provider'), findsNothing);
    expect(find.text('Confirm arrival'), findsOneWidget);
  });

  testWidgets('tapping a regional card opens its complete delivery details',
      (tester) async {
    _useLargeViewport(tester);
    final delivery = _regional(
      id: 7,
      status: DeliveryStatus.dispatched,
      distributorName: 'Asha Distributor',
      distributorPhone: '0711111111',
      recipientName: 'Neema Recipient',
      recipientPhone: '0722222222',
      region: 'Mwanza',
      district: 'Nyamagana',
      busStop: 'Buzuruga',
      busFare: 4200,
      notes: 'Handle with care',
      items: const [
        DeliveryItem(
          id: 15,
          deliveryId: 7,
          exgoOrderId: 'EXGO-REG-123',
          sortOrder: 0,
        ),
      ],
      ticket: _ticket(
        deliveryId: 7,
        providerName: 'Kilimanjaro Express',
        ticketNumber: 'TKT-REG-123',
        routeTo: 'Mwanza',
        transportFare: 4200,
        notes: 'Platform 4',
        dispatcherName: 'Test Manager',
      ),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([delivery]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('View full details'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('regional-delivery-details-sheet')),
        findsOneWidget);
    expect(find.text('Asha Distributor'), findsOneWidget);
    expect(find.text('0711111111'), findsOneWidget);
    expect(find.text('Neema Recipient'), findsWidgets);
    expect(find.text('0722222222'), findsOneWidget);
    expect(find.text('Mwanza'), findsWidgets);
    expect(find.text('Nyamagana'), findsOneWidget);
    expect(find.text('Buzuruga'), findsOneWidget);
    expect(find.text('EXGO-REG-123'), findsOneWidget);
    expect(find.text('Kilimanjaro Express'), findsOneWidget);
    expect(find.text('TKT-REG-123'), findsOneWidget);
    expect(find.text('Dar es Salaam'), findsOneWidget);
    expect(find.text('Platform 4'), findsOneWidget);
    expect(find.text('Test Manager'), findsOneWidget);
    expect(find.text('Handle with care'), findsOneWidget);
  });

  // ─── Assign flow ────────────────────────────────────────
  testWidgets('assign calls API + shows snackbar + refreshes', (tester) async {
    _useLargeViewport(tester);
    final batched = _regional(id: 7, status: DeliveryStatus.batched);
    final assigned = _regional(id: 7, status: DeliveryStatus.assigned);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([batched]),
      assignResult: ApiSuccess(assigned),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Assign to me'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.assignCallCount, 1);
    expect(repo.lastAssignedId, 7);
    expect(
      find.text('Dispatcher assigned. Ready to dispatch.'),
      findsOneWidget,
    );
  });

  testWidgets('assign failure shows error snackbar', (tester) async {
    _useLargeViewport(tester);
    final batched = _regional(id: 7, status: DeliveryStatus.batched);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([batched]),
      assignResult: const ApiFailure(
        Failure(
          type: FailureType.validation,
          message: 'Delivery is not in batched state.',
        ),
      ),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Assign to me'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.assignCallCount, 1);
    expect(find.text('Delivery is not in batched state.'), findsOneWidget);
  });

  // ─── Dispatch flow ──────────────────────────────────────
  testWidgets('dispatch form offers optional ticket and default route origin',
      (tester) async {
    _useLargeViewport(tester);
    final assigned = _regional(
      id: 7,
      status: DeliveryStatus.assigned,
      region: 'Arusha',
      busFare: 3500,
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([assigned]),
      dispatchResult: ApiSuccess(assigned),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dispatch via provider'));
    await tester.pumpAndSettle();

    expect(find.text('Dispatch ODS-REG-1'), findsOneWidget);
    expect(find.text('Provider name'), findsOneWidget);
    expect(find.text('Ticket number (optional)'), findsOneWidget);
    expect(find.text('Route from'), findsOneWidget);
    expect(find.text('Route to'), findsOneWidget);
    expect(find.text('Dar es Salaam'), findsOneWidget);
    expect(find.text('Arusha'), findsWidgets);
    expect(find.text('3500'), findsWidgets);
  });

  testWidgets('dispatch form Cancel does not call API', (tester) async {
    _useLargeViewport(tester);
    final assigned = _regional(id: 7, status: DeliveryStatus.assigned);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([assigned]),
      dispatchResult: ApiSuccess(assigned),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dispatch via provider'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(repo.dispatchCallCount, 0);
  });

  testWidgets('dispatch form still requires provider name', (tester) async {
    _useLargeViewport(tester);
    final assigned = _regional(
      id: 7,
      status: DeliveryStatus.assigned,
      region: 'Arusha',
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([assigned]),
      dispatchResult: ApiSuccess(assigned),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dispatch via provider'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Dispatch'));
    await tester.pumpAndSettle();

    expect(find.text('Required'), findsOneWidget);
    expect(repo.dispatchCallCount, 0);
  });

  testWidgets('dispatch omits ticket number and submits selected route',
      (tester) async {
    _useLargeViewport(tester);
    final assigned = _regional(
      id: 7,
      status: DeliveryStatus.assigned,
      region: 'Arusha',
    );
    final dispatched = _regional(
      id: 7,
      status: DeliveryStatus.dispatched,
      ticket: _ticket(ticketNumber: null),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([assigned]),
      dispatchResult: ApiSuccess(dispatched),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dispatch via provider'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Provider name'),
      'Kilimanjaro Express',
    );
    expect(find.text('Dar es Salaam'), findsOneWidget);
    await tester.tap(find.byKey(const Key('route-from-dropdown')));
    await tester.pumpAndSettle();
    for (final region in [
      'Dar es Salaam',
      'Mbeya',
      'Mwanza',
      'Arusha',
    ]) {
      expect(find.text(region), findsWidgets);
    }
    await tester.tap(find.text('Mbeya').last);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Dispatch'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.dispatchCallCount, 1);
    expect(repo.lastDispatchedId, 7);
    expect(repo.lastTicketNumber, isNull);
    expect(repo.lastRouteFrom, 'Mbeya');
    expect(find.text('Dispatched via Kilimanjaro Express.'), findsOneWidget);
  });

  testWidgets('dispatch failure shows error snackbar', (tester) async {
    _useLargeViewport(tester);
    final assigned = _regional(
      id: 7,
      status: DeliveryStatus.assigned,
      region: 'Arusha',
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([assigned]),
      dispatchResult: const ApiFailure(
        Failure(
          type: FailureType.validation,
          message: 'This delivery already has a dispatch ticket.',
        ),
      ),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dispatch via provider'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Provider name'),
      'Express',
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Dispatch'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.dispatchCallCount, 1);
    expect(
      find.text('This delivery already has a dispatch ticket.'),
      findsOneWidget,
    );
  });

  // ─── Confirm arrival flow (9.5) ─────────────────────────
  testWidgets('tapping Confirm arrival opens confirm dialog', (tester) async {
    _useLargeViewport(tester);
    final dispatched = _regional(
      id: 7,
      trackingId: 'ODS-DISP-7',
      status: DeliveryStatus.dispatched,
      region: 'Arusha',
      ticket: _ticket(deliveryId: 7),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([dispatched]),
      confirmArrivalResult: ApiSuccess(dispatched),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm arrival'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm arrival?'), findsOneWidget);
    expect(
      find.textContaining('ODS-DISP-7 reached Arusha'),
      findsOneWidget,
    );
  });

  testWidgets('Cancel in confirm-arrival dialog does not call API',
      (tester) async {
    _useLargeViewport(tester);
    final dispatched = _regional(
      id: 7,
      status: DeliveryStatus.dispatched,
      ticket: _ticket(deliveryId: 7),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([dispatched]),
      confirmArrivalResult: ApiSuccess(dispatched),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm arrival'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(repo.confirmArrivalCallCount, 0);
  });

  testWidgets('confirming arrival calls API + shows snackbar', (tester) async {
    _useLargeViewport(tester);
    final dispatched = _regional(
      id: 7,
      status: DeliveryStatus.dispatched,
      ticket: _ticket(deliveryId: 7),
    );
    final delivered = _regional(
      id: 7,
      status: DeliveryStatus.delivered,
      ticket: _ticket(deliveryId: 7),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([dispatched]),
      confirmArrivalResult: ApiSuccess(delivered),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm arrival'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.confirmArrivalCallCount, 1);
    expect(repo.lastConfirmedArrivalId, 7);
    expect(
      find.text('Arrival confirmed. Delivery complete.'),
      findsOneWidget,
    );
  });

  testWidgets('confirm-arrival failure shows error snackbar', (tester) async {
    _useLargeViewport(tester);
    final dispatched = _regional(
      id: 7,
      status: DeliveryStatus.dispatched,
      ticket: _ticket(deliveryId: 7),
    );
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([dispatched]),
      confirmArrivalResult: const ApiFailure(
        Failure(
          type: FailureType.validation,
          message: 'Delivery is not in dispatched state.',
        ),
      ),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm arrival'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.confirmArrivalCallCount, 1);
    expect(
      find.text('Delivery is not in dispatched state.'),
      findsOneWidget,
    );
  });

  testWidgets('manager can use regional operations without dispatcher flag',
      (tester) async {
    _useLargeViewport(tester);
    final delivery = _regional(
      status: DeliveryStatus.paid,
      distributorName: 'Asha Distributor',
      recipientName: 'Neema Recipient',
      region: 'Mwanza',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(_managerUser()),
          managerRegionalProvider.overrideWith((ref) async => [delivery]),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: ManagerRegionalTab()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ODS-REG-1'), findsOneWidget);
    expect(find.text('Dispatch via provider'), findsOneWidget);
    expect(find.text('Assign to me'), findsNothing);
    expect(find.text('Regional dispatch access required.'), findsNothing);

    await tester.tap(find.text('View full details'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('regional-delivery-details-sheet')),
        findsOneWidget);
    expect(find.text('Asha Distributor'), findsOneWidget);
    expect(find.text('Neema Recipient'), findsWidgets);
  });

  // ─── Multi-select & PDF export ──────────────────────────
  testWidgets('select mode shows count, select-all and export bar',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, trackingId: 'ODS-REG-1', recipientName: 'Amina'),
        _regional(id: 2, trackingId: 'ODS-REG-2', recipientName: 'Baraka'),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('regional-select-mode-button')));
    await tester.pumpAndSettle();

    expect(find.text('0 selected'), findsOneWidget);
    expect(find.text('Select all'), findsOneWidget);
    expect(find.text('Export & share PDF'), findsOneWidget);

    // Export is disabled until something is selected.
    final exportButton = tester.widget<FilledButton>(
      find.byKey(const Key('regional-export-share-pdf')),
    );
    expect(exportButton.onPressed, isNull);

    await tester.tap(find.text('Select all'));
    await tester.pumpAndSettle();
    expect(find.text('2 selected'), findsOneWidget);

    // Tapping a card in selection mode toggles it instead of opening details.
    await tester.tap(find.byKey(const Key('regional-card-details-1')));
    await tester.pumpAndSettle();
    expect(find.text('1 selected'), findsOneWidget);
    expect(find.byKey(const Key('regional-delivery-details-sheet')),
        findsNothing);
  });

  testWidgets('long-press enters selection mode with that card selected',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, trackingId: 'ODS-REG-1', recipientName: 'Amina'),
        _regional(id: 2, trackingId: 'ODS-REG-2', recipientName: 'Baraka'),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.longPress(find.byKey(const Key('regional-card-details-2')));
    await tester.pumpAndSettle();

    expect(find.text('1 selected'), findsOneWidget);
    expect(find.byKey(const Key('regional-export-share-pdf')), findsOneWidget);
  });

  testWidgets('closing selection mode restores normal card behaviour',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, trackingId: 'ODS-REG-1', recipientName: 'Amina'),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('regional-select-mode-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('regional-export-share-pdf')), findsOneWidget);

    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('regional-export-share-pdf')), findsNothing);

    await tester.tap(find.byKey(const Key('regional-card-details-1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('regional-delivery-details-sheet')),
        findsOneWidget);
  });

  testWidgets('export shows error snackbar when share fails', (tester) async {
    _useLargeViewport(tester);
    // Simulate the platform share channel failing.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('net.nfet.printing'),
      (call) async => throw PlatformException(code: 'share_failed'),
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('net.nfet.printing'),
        null,
      );
    });

    final repo = _FakeDeliveryRepo(
      listResult: ApiSuccess<List<Delivery>>([
        _regional(id: 1, trackingId: 'ODS-REG-1', recipientName: 'Amina'),
      ]),
    );

    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('regional-select-mode-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select all'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('regional-export-share-pdf')));
    await tester.pumpAndSettle();

    expect(find.text('Could not create the PDF. Please try again.'),
        findsOneWidget);
  });
}
