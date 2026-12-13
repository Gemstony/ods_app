import 'dart:async';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/delivery_item.dart';
import 'package:ods_app/data/models/dispatcher_ticket.dart';
import 'package:ods_app/data/models/payment.dart';
import 'package:ods_app/data/models/payment_method.dart' as pm;
import 'package:ods_app/data/models/verification_issue_result.dart';
import 'package:ods_app/data/repositories/delivery_repository.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';
import 'package:ods_app/features/shared/presentation/screens/delivery_detail_screen.dart';

void _useLargeViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Delivery _delivery({
  ServiceType serviceType = ServiceType.receive,
  DeliveryStatus status = DeliveryStatus.paid,
  String? recipientName,
  String? recipientPhone,
  String? distributorName,
  String? distributorPhone,
  String? pickupContactPhone,
  int? pickupBranchId,
  String? pickupBranchName,
  String? pickupBranchAddress,
  String? destinationAddress = '456 Upanga',
  String? destinationRegion,
  String? destinationDistrict,
  String? destinationBusStop,
  double? busCargoFare,
  double? distanceKm,
  double? ratePerKm,
  double? minimumFee,
  int? roundingIncrement,
  double? calculatedFee,
  int? riderId,
  String? riderName,
  DateTime? assignedAt,
  DateTime? acceptedAt,
  DateTime? pickedUpAt,
  DateTime? deliveredAt,
  String? batchId,
  List<DeliveryItem>? items,
  DispatcherTicket? dispatcherTicket,
  Payment? payment,
  List<Payment>? payments,
  double totalAmount = 2000,
  String paymentStatus = 'unpaid',
  double amountPaid = 0,
  double remainingBalance = 0,
  String? rejectionReason,
  String? notes,
}) =>
    Delivery(
      id: 1,
      trackingId: 'ODS-20261104-ABC123',
      distributorId: 42,
      serviceType: serviceType,
      status: status,
      rawStatus: status.name,
      discountAmount: 0,
      currency: 'TZS',
      totalAmount: totalAmount,
      paymentStatus: paymentStatus,
      amountPaid: amountPaid,
      remainingBalance: remainingBalance,
      rejectionReason: rejectionReason,
      odsDeliveryFee: 2000,
      pickupAddress: '123 Kariakoo',
      distributorName: distributorName,
      distributorPhone: distributorPhone,
      pickupContactPhone: pickupContactPhone,
      pickupBranchId: pickupBranchId,
      pickupBranchName: pickupBranchName,
      pickupBranchAddress: pickupBranchAddress,
      destinationAddress: destinationAddress,
      destinationRegion: destinationRegion,
      destinationDistrict: destinationDistrict,
      destinationBusStop: destinationBusStop,
      busCargoFare: busCargoFare,
      distanceKm: distanceKm,
      ratePerKm: ratePerKm,
      minimumFee: minimumFee,
      roundingIncrement: roundingIncrement,
      calculatedFee: calculatedFee,
      riderId: riderId,
      riderName: riderName,
      assignedAt: assignedAt,
      acceptedAt: acceptedAt,
      pickedUpAt: pickedUpAt,
      deliveredAt: deliveredAt,
      batchId: batchId,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
      items: items,
      dispatcherTicket: dispatcherTicket,
      payment: payment,
      payments: payments,
      notes: notes,
      createdAt: DateTime(2026, 11, 4, 10, 0),
    );

Widget _wrap(Widget screen) => MaterialApp(theme: AppTheme.light, home: screen);

VerificationIssueResult _verificationResult() => VerificationIssueResult(
      deliveryId: 1,
      trackingId: 'ODS-20261104-ABC123',
      distributorCode: IssuedCode(
        code: '123456',
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
      ),
      recipientCode: IssuedCode(
        code: '789012',
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
      ),
      warning: 'Copy these codes now.',
    );

class _VerificationDeliveryRepo extends DeliveryRepository {
  _VerificationDeliveryRepo({
    VerificationCodesSnapshot? snapshot,
    ManagerVerificationCodeSnapshot? managerSnapshot,
  })  : snapshot = snapshot ??
            const VerificationCodesSnapshot(
              hasCodes: false,
              requiresReplacement: false,
              result: null,
            ),
        managerSnapshot = managerSnapshot ??
            const ManagerVerificationCodeSnapshot(
              hasCode: false,
              requiresReplacement: false,
              managerCode: null,
            ),
        super(dio: Dio());

  VerificationCodesSnapshot snapshot;
  ManagerVerificationCodeSnapshot managerSnapshot;
  int issueCount = 0;
  int lookupCount = 0;
  int managerLookupCount = 0;

  @override
  Future<ApiResult<VerificationCodesSnapshot>> getVerificationCodes(
    int deliveryId,
  ) async {
    lookupCount++;
    return ApiSuccess(snapshot);
  }

  @override
  Future<ApiResult<ManagerVerificationCodeSnapshot>> getManagerVerificationCode(
      int deliveryId) async {
    managerLookupCount++;
    return ApiSuccess(managerSnapshot);
  }

  @override
  Future<ApiResult<VerificationIssueResult>> issueVerificationCodes(
    int deliveryId,
  ) async {
    issueCount++;
    final result = _verificationResult();
    snapshot = VerificationCodesSnapshot(
      hasCodes: true,
      requiresReplacement: false,
      result: result,
    );
    return ApiSuccess(result);
  }
}

void main() {
  test('parses database-restored verification code pairs', () {
    final snapshot = VerificationCodesSnapshot.fromJson({
      'delivery_id': 1,
      'tracking_id': 'ODS-20261104-ABC123',
      'has_codes': true,
      'requires_replacement': false,
      'codes': {
        'distributor': {
          'code': '123456',
          'expires_at': '2026-12-11T12:00:00+03:00',
        },
        'recipient': {
          'code': '789012',
          'expires_at': '2026-12-11T12:00:00+03:00',
        },
      },
    });

    expect(snapshot.hasCodes, isTrue);
    expect(snapshot.requiresReplacement, isFalse);
    expect(snapshot.result?.distributorCode.code, '123456');
    expect(snapshot.result?.recipientCode.code, '789012');
  });

  test('marks hash-only legacy code records for replacement', () {
    final snapshot = VerificationCodesSnapshot.fromJson({
      'delivery_id': 1,
      'tracking_id': 'ODS-20261104-ABC123',
      'has_codes': false,
      'requires_replacement': true,
      'codes': null,
    });

    expect(snapshot.hasCodes, isFalse);
    expect(snapshot.requiresReplacement, isTrue);
    expect(snapshot.result, isNull);
  });

  test('parses the manager-only pickup code response', () {
    final snapshot = ManagerVerificationCodeSnapshot.fromJson({
      'delivery_id': 1,
      'tracking_id': 'ODS-20261104-ABC123',
      'has_code': true,
      'requires_replacement': false,
      'manager_code': {
        'code': '123456',
        'expires_at': '2026-12-11T12:00:00+03:00',
      },
    });

    expect(snapshot.hasCode, isTrue);
    expect(snapshot.managerCode?.code, '123456');
    expect(snapshot.requiresReplacement, isFalse);
  });

  testWidgets('renders header with tracking ID and status', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(delivery: _delivery()),
    ));
    await tester.pumpAndSettle();

    expect(find.text('ODS-20261104-ABC123'), findsWidgets);
    expect(find.text('Ready for pickup'), findsWidgets);
    expect(find.text('Receive'), findsWidgets);
  });

  testWidgets('shows balance and rejection reason on unpaid orders',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(DeliveryDetailScreen(
      delivery: _delivery(
        status: DeliveryStatus.pending_payment,
        paymentStatus: 'partial',
        amountPaid: 500,
        remainingBalance: 1500,
      ),
    )));
    expect(find.text('Partial Payment'), findsOneWidget);
    expect(find.textContaining('Remaining: TZS 1500'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(_wrap(DeliveryDetailScreen(
      delivery: _delivery(
        status: DeliveryStatus.pending_payment,
        paymentStatus: 'rejected',
        remainingBalance: 2000,
        rejectionReason: 'Incorrect receipt number',
      ),
    )));
    expect(find.text('Payment Rejected'), findsOneWidget);
    expect(find.text('Reason: Incorrect receipt number'), findsOneWidget);
  });

  testWidgets('renders route section', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(delivery: _delivery()),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Route'), findsOneWidget);
    expect(find.text('123 Kariakoo'), findsOneWidget);
    expect(find.text('456 Upanga'), findsOneWidget);
  });

  testWidgets('recipient section only shown for Send/Regional', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(
          serviceType: ServiceType.send,
          recipientName: 'Jane Doe',
          recipientPhone: '0755123456',
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Recipient'), findsOneWidget);
    expect(find.text('Jane Doe'), findsOneWidget);
    expect(find.text('0755123456'), findsOneWidget);
  });

  testWidgets('shows distributor details and tap-to-call contact buttons',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(
          status: DeliveryStatus.assigned,
          distributorName: 'Asha Distributor',
          distributorPhone: '0711111111',
          pickupContactPhone: '+255 712 222 222',
          recipientName: 'Jane Doe',
          recipientPhone: '0755123456',
          pickupBranchId: 9,
          pickupBranchName: 'Kariakoo Branch',
          pickupBranchAddress: 'Market Street',
          distanceKm: 3.5,
          ratePerKm: 500,
          minimumFee: 1000,
          roundingIncrement: 500,
          calculatedFee: 2000,
          riderId: 27,
          riderName: 'Rider One',
          assignedAt: DateTime(2026, 11, 4, 11),
          acceptedAt: DateTime(2026, 11, 4, 12),
          batchId: 'BATCH-9',
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Asha Distributor'), findsOneWidget);
    expect(find.text('#42'), findsWidgets);
    expect(find.text('Kariakoo Branch (#9)'), findsOneWidget);
    expect(find.text('Rider One (#27)'), findsOneWidget);
    expect(find.text('BATCH-9'), findsOneWidget);
    expect(find.text('3.5 km'), findsOneWidget);
    expect(find.text('TZS 500'), findsWidgets);
    expect(find.text('0711111111'), findsOneWidget);
    expect(find.text('+255 712 222 222'), findsOneWidget);
    expect(find.text('0755123456'), findsOneWidget);

    for (final key in [
      'call-phone-distributor',
      'call-phone-pickup-contact',
      'call-phone-recipient',
    ]) {
      final button = tester.widget<OutlinedButton>(find.byKey(Key(key)));
      expect(button.onPressed, isNotNull);
    }
  });

  testWidgets('keeps generated codes visible and views them without reissuing',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _VerificationDeliveryRepo();
    var refreshCount = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [deliveryRepositoryProvider.overrideWithValue(repo)],
        child: _wrap(
          DeliveryDetailScreen(
            delivery: _delivery(payments: []),
            showDistributorVerification: true,
            onRefresh: () async {
              refreshCount++;
              return _delivery(status: DeliveryStatus.picked_up);
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Generate verification codes'));
    await tester.tap(find.text('Generate verification codes'));
    await tester.pumpAndSettle();
    expect(find.text('123456'), findsWidgets);

    await tester.tap(find.text('Done — I have saved the codes'));
    await tester.pumpAndSettle();

    expect(find.text('123456'), findsOneWidget);
    expect(find.text('789012'), findsOneWidget);
    expect(find.byTooltip('Copy'), findsNWidgets(2));
    expect(repo.issueCount, 1);

    final refreshFuture = tester
        .state<RefreshIndicatorState>(
          find.byType(RefreshIndicator),
        )
        .show();
    await tester.pump();
    await tester.pumpAndSettle();
    await refreshFuture;
    expect(refreshCount, 1);
    expect(find.text('Picked up'), findsWidgets);
    expect(find.text('123456'), findsOneWidget);
    expect(find.text('789012'), findsOneWidget);

    await tester.tap(find.text('View generated codes'));
    await tester.pumpAndSettle();
    expect(find.text('123456'), findsWidgets);
    expect(repo.issueCount, 1);

    await tester.tap(find.text('Done — I have saved the codes'));
    await tester.pumpAndSettle();
    expect(find.text('123456'), findsOneWidget);
    expect(repo.issueCount, 1);
    expect(repo.lookupCount, 2);
  });

  testWidgets('loads saved codes from the server after reopening the detail',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _VerificationDeliveryRepo(
      snapshot: VerificationCodesSnapshot(
        hasCodes: true,
        requiresReplacement: false,
        result: _verificationResult(),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [deliveryRepositoryProvider.overrideWithValue(repo)],
        child: _wrap(
          DeliveryDetailScreen(
            delivery: _delivery(status: DeliveryStatus.picked_up),
            showDistributorVerification: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('123456'), findsOneWidget);
    expect(find.text('789012'), findsOneWidget);
    expect(find.text('View generated codes'), findsOneWidget);
    expect(find.text('Generate verification codes'), findsNothing);
    expect(repo.lookupCount, 1);
    expect(repo.issueCount, 0);
  });

  testWidgets('offers replacement codes when saved codes are unrecoverable',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _VerificationDeliveryRepo(
      snapshot: const VerificationCodesSnapshot(
        hasCodes: false,
        requiresReplacement: true,
        result: null,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [deliveryRepositoryProvider.overrideWithValue(repo)],
        child: _wrap(
          DeliveryDetailScreen(
            delivery: _delivery(),
            showDistributorVerification: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Previous codes are no longer recoverable'),
        findsOneWidget);
    expect(find.text('Generate replacement codes'), findsOneWidget);
  });

  testWidgets('manager sees only the pickup code and cannot issue codes',
      (tester) async {
    _useLargeViewport(tester);
    final repo = _VerificationDeliveryRepo(
      managerSnapshot: ManagerVerificationCodeSnapshot(
        hasCode: true,
        requiresReplacement: false,
        managerCode: IssuedCode(
          code: '123456',
          expiresAt: DateTime.now().add(const Duration(hours: 24)),
        ),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [deliveryRepositoryProvider.overrideWithValue(repo)],
        child: _wrap(
          DeliveryDetailScreen(
            delivery: _delivery(status: DeliveryStatus.accepted),
            showManagerVerification: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Manager code'), findsOneWidget);
    expect(find.text('123456'), findsOneWidget);
    expect(find.text('789012'), findsNothing);
    expect(find.text('Generate verification codes'), findsNothing);
    expect(find.text('View generated codes'), findsNothing);
    expect(repo.managerLookupCount, 1);
    expect(repo.issueCount, 0);
  });

  testWidgets('items section renders when items present', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(items: const [
          DeliveryItem(
            id: 1,
            deliveryId: 1,
            sortOrder: 0,
            productName: 'Salmon Oil',
            productCode: 'SLM-001',
            quantity: 2,
          ),
        ]),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.textContaining('Items'), findsOneWidget);
    expect(find.text('2 × Salmon Oil'), findsOneWidget);
    expect(find.text('SLM-001'), findsOneWidget);
  });

  testWidgets('regional delivery shows bus stop', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      const DeliveryDetailScreen(
        delivery: Delivery(
          id: 1,
          trackingId: 'ODS-REG',
          distributorId: 42,
          serviceType: ServiceType.regional,
          status: DeliveryStatus.paid,
          rawStatus: 'paid',
          discountAmount: 0,
          currency: 'TZS',
          destinationRegion: 'Arusha',
          destinationDistrict: 'Arusha City',
          destinationBusStop: 'Nairobi Road',
          odsDeliveryFee: 2000,
          busCargoFare: 3500,
          totalAmount: 5500,
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Nairobi Road'), findsOneWidget);
    expect(find.text('Arusha · Arusha City'), findsOneWidget);
  });

  testWidgets('regional details include order and provider ticket records',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(
          serviceType: ServiceType.regional,
          status: DeliveryStatus.dispatched,
          recipientName: 'Neema Recipient',
          recipientPhone: '0712345678',
          destinationAddress: null,
          destinationRegion: 'Mwanza',
          destinationDistrict: 'Nyamagana',
          destinationBusStop: 'Buzuruga',
          busCargoFare: 4200,
          items: const [
            DeliveryItem(
              id: 8,
              deliveryId: 1,
              sortOrder: 0,
              exgoOrderId: 'EXGO-REG-22',
              notes: 'Two cartons',
            ),
          ],
          dispatcherTicket: DispatcherTicket(
            id: 10,
            deliveryId: 1,
            dispatcherId: 3,
            providerName: 'Kilimanjaro Express',
            providerType: 'bus',
            ticketNumber: 'TKT-100',
            routeFrom: 'Dar es Salaam',
            routeTo: 'Mwanza',
            transportFare: 4200,
            currency: 'TZS',
            issuedAt: DateTime(2026, 11, 4, 14),
            providerConfirmedAt: DateTime(2026, 11, 4, 15),
            providerConfirmedBy: 8,
            ticketImagePath: 'tickets/regional-10.jpg',
            notes: 'Handed to the station supervisor',
            dispatcherName: 'Manager One',
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Order ID'), findsOneWidget);
    expect(find.textContaining('EXGO-REG-22'), findsOneWidget);
    expect(find.text('Neema Recipient'), findsOneWidget);
    expect(find.text('0712345678'), findsOneWidget);
    expect(find.text('Mwanza · Nyamagana'), findsOneWidget);
    expect(find.text('Buzuruga'), findsOneWidget);
    expect(find.text('Kilimanjaro Express'), findsOneWidget);
    expect(find.text('TKT-100'), findsOneWidget);
    expect(find.text('Route from'), findsOneWidget);
    expect(find.text('Transport fare'), findsOneWidget);
    expect(find.text('Manager One (#3)'), findsOneWidget);
    expect(find.text('Attachment recorded'), findsOneWidget);
    expect(find.text('Handed to the station supervisor'), findsOneWidget);
  });

  testWidgets('extra sections rendered when provided', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(),
        extraSections: const [
          Card(
              child:
                  Padding(padding: EdgeInsets.all(8), child: Text('Extra A'))),
          Card(
              child:
                  Padding(padding: EdgeInsets.all(8), child: Text('Extra B'))),
        ],
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Extra A'), findsOneWidget);
    expect(find.text('Extra B'), findsOneWidget);
  });

  testWidgets('notes section rendered when provided', (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(delivery: _delivery(notes: 'Handle with care')),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Notes'), findsOneWidget);
    expect(find.text('Handle with care'), findsOneWidget);
  });

  testWidgets('payment details show method, destination and payer',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(
        delivery: _delivery(
          payment: Payment(
            id: 7,
            deliveryId: 1,
            stage: PaymentStage.full,
            amount: 2000,
            currency: 'TZS',
            method: PaymentMethod.manual,
            paymentMethodId: 3,
            paymentMethodName: 'Bank Transfer',
            paymentMethod: const pm.PaymentMethod(
              id: 3,
              name: 'Bank Transfer',
              slug: 'bank_transfer',
              isSystem: false,
              isActive: true,
              paymentNumber: '0152444555',
              paymentName: 'ODS Logistics Ltd',
            ),
            payerName: 'Asha Distributor',
            paymentReference: 'TXN-998877',
            status: PaymentStatus.completed,
            reference: 'PAY-20261212-ABCDEF',
            initiatedBy: 42,
            initiatedAt: DateTime(2026, 12, 12, 9, 0),
            paidAt: DateTime(2026, 12, 12, 9, 5),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment History'), findsOneWidget);
    expect(find.text('Bank Transfer'), findsWidgets);
    expect(find.text('0152444555 — ODS Logistics Ltd'), findsOneWidget);
    expect(find.text('Asha Distributor'), findsOneWidget);
    expect(find.text('TXN-998877'), findsOneWidget);
    expect(find.text('Approved'), findsOneWidget);
  });

  testWidgets('payment summary shows zero paid when no payments exist',
      (tester) async {
    _useLargeViewport(tester);
    await tester.pumpWidget(_wrap(
      DeliveryDetailScreen(delivery: _delivery()),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment History'), findsOneWidget);
    expect(find.text('No payments'), findsOneWidget);
    expect(find.text('Total Paid'), findsOneWidget);
  });

  testWidgets('shows all installments and cumulative totals, not only latest',
      (tester) async {
    _useLargeViewport(tester);
    final first = Payment(
      id: 10,
      deliveryId: 1,
      stage: PaymentStage.full,
      amount: 2000,
      currency: 'TZS',
      method: PaymentMethod.manual,
      paymentMethodName: 'Bank Transfer',
      status: PaymentStatus.completed,
      reference: 'PAY-1',
      initiatedBy: 42,
      initiatedAt: DateTime(2026, 12, 10, 9),
      paidAt: DateTime(2026, 12, 10, 10),
    );
    final rejected = Payment(
      id: 11,
      deliveryId: 1,
      stage: PaymentStage.full,
      amount: 500,
      currency: 'TZS',
      method: PaymentMethod.manual,
      status: PaymentStatus.failed,
      failureReason: 'Receipt could not be verified',
      reference: 'PAY-2',
      initiatedBy: 42,
      initiatedAt: DateTime(2026, 12, 11, 9),
    );
    final finalPayment = Payment(
      id: 12,
      deliveryId: 1,
      stage: PaymentStage.full,
      amount: 500,
      currency: 'TZS',
      method: PaymentMethod.cash,
      status: PaymentStatus.completed,
      reference: 'PAY-3',
      initiatedBy: 42,
      initiatedAt: DateTime(2026, 12, 12, 9),
    );

    await tester.pumpWidget(_wrap(DeliveryDetailScreen(
      delivery: _delivery(
        totalAmount: 2500,
        amountPaid: 2500,
        remainingBalance: 0,
        payment: finalPayment,
        payments: [first, rejected, finalPayment],
      ),
    )));
    await tester.pumpAndSettle();

    expect(find.text('Payment History'), findsOneWidget);
    expect(find.text('Order total'), findsOneWidget);
    expect(find.text('Total Paid'), findsOneWidget);
    expect(find.text('Remaining'), findsOneWidget);
    expect(find.text('TZS 2500'), findsWidgets);
    expect(find.text('TZS 0'), findsOneWidget);
    expect(find.text('TZS 2000'), findsNWidgets(2));
    expect(find.text('TZS 500'), findsNWidgets(2));
    expect(find.text('Bank Transfer'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.text('Approved'), findsNWidgets(2));
    expect(find.text('Payment Rejected'), findsOneWidget);
    expect(find.text('Receipt could not be verified'), findsOneWidget);
    expect(find.text('Paid at'), findsWidgets);
  });

  testWidgets('opens list delivery with fresh full payment history',
      (tester) async {
    _useLargeViewport(tester);
    Payment installment(int id, double amount) => Payment(
          id: id,
          deliveryId: 1,
          stage: PaymentStage.full,
          amount: amount,
          currency: 'TZS',
          method: PaymentMethod.cash,
          status: PaymentStatus.completed,
          reference: 'PAY-$id',
          initiatedBy: 42,
          initiatedAt: DateTime(2026, 12, 12, 9),
        );

    final first = installment(1, 2000);
    final latest = installment(2, 500);
    var detailRequests = 0;
    final detailResponse = Completer<Delivery?>();
    await tester.pumpWidget(_wrap(DeliveryDetailScreen(
      delivery: _delivery(
        totalAmount: 2500,
        amountPaid: 2500,
        payment: latest,
      ),
      onRefresh: () {
        detailRequests++;
        return detailResponse.future;
      },
    )));
    await tester.pump();

    expect(detailRequests, 1);
    expect(find.text('TZS 500'), findsNothing);

    detailResponse.complete(_delivery(
      totalAmount: 2500,
      amountPaid: 2500,
      payment: latest,
      payments: [first, latest],
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment History'), findsOneWidget);
    expect(find.text('TZS 2000'), findsNWidgets(2)); // fee + first payment
    expect(find.text('TZS 500'), findsOneWidget);
    expect(find.text('Approved'), findsNWidgets(2));
  });

  testWidgets('pending installment does not inflate the paid balance',
      (tester) async {
    _useLargeViewport(tester);
    final pending = Payment(
      id: 14,
      deliveryId: 1,
      stage: PaymentStage.full,
      amount: 500,
      currency: 'TZS',
      method: PaymentMethod.cash,
      status: PaymentStatus.pending,
      reference: 'PAY-4',
      initiatedBy: 42,
      initiatedAt: DateTime(2026, 12, 12, 9),
    );
    await tester.pumpWidget(_wrap(DeliveryDetailScreen(
      delivery: _delivery(
        status: DeliveryStatus.pending_payment,
        amountPaid: 0,
        remainingBalance: 2000,
        payments: [pending],
      ),
    )));

    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('Total Paid'), findsOneWidget);
    expect(find.text('TZS 0'), findsOneWidget);
    expect(find.text('TZS 500'), findsOneWidget);
  });

  testWidgets('failed ClickPesa attempt shows reason and remains retryable',
      (tester) async {
    _useLargeViewport(tester);
    final failed = Payment(
      id: 20,
      deliveryId: 1,
      stage: PaymentStage.full,
      amount: 2000,
      currency: 'TZS',
      method: PaymentMethod.clickpesa,
      status: PaymentStatus.cancelled,
      failureReason: 'Customer declined',
      reference: 'PAY-20',
      initiatedBy: 42,
      initiatedAt: DateTime(2026, 12, 12, 9),
    );
    await tester.pumpWidget(ProviderScope(
        child: _wrap(DeliveryDetailScreen(
      delivery: _delivery(
        status: DeliveryStatus.pending_payment,
        remainingBalance: 2000,
        payments: [failed],
      ),
      showDistributorPayment: true,
    ))));
    await tester.pump();

    expect(find.textContaining('ClickPesa Cancelled: Customer declined'),
        findsOneWidget);
    expect(find.text('Pay TZS 2000'), findsOneWidget);
  });
}
