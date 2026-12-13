import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/payment.dart' as payment_model;
import 'package:ods_app/features/distributor/presentation/widgets/payment_action_section.dart';
import 'package:ods_app/widgets/app_button.dart';

Delivery _delivery({
  DeliveryStatus status = DeliveryStatus.pending_payment,
  double? totalAmount = 5000,
  bool manualPaymentPending = false,
  List<payment_model.Payment>? payments,
}) {
  return Delivery(
    id: 1,
    trackingId: 'ODS-TEST-1',
    distributorId: 42,
    serviceType: ServiceType.receive,
    status: status,
    rawStatus: status.name,
    discountAmount: 0,
    currency: 'TZS',
    totalAmount: totalAmount,
    remainingBalance: totalAmount ?? 0,
    manualPaymentPending: manualPaymentPending,
    payments: payments,
  );
}

Widget _wrap({
  required Delivery delivery,
  required Future<void> Function() onRefresh,
  Future<Delivery?> Function()? onCheckStatus,
}) {
  return ProviderScope(
    child: MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: PaymentActionSection(
          delivery: delivery,
          onRefresh: onRefresh,
          onCheckStatus: onCheckStatus ?? () async => delivery,
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(AppConfig.initialize);

  testWidgets('renders CTA when delivery is pending_payment', (tester) async {
    await tester.pumpWidget(_wrap(
      delivery: _delivery(),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment required'), findsOneWidget);
    expect(find.textContaining('Pay '), findsOneWidget);
  });

  testWidgets('shows amount in CTA label', (tester) async {
    await tester.pumpWidget(_wrap(
      delivery: _delivery(totalAmount: 7500),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.text('Pay TZS 7500'), findsOneWidget);
  });

  testWidgets(
      'pending ClickPesa asks for PIN and offers status check, not retry',
      (tester) async {
    final payment = payment_model.Payment.fromJson({
      'id': 3,
      'delivery_id': 1,
      'stage': 'full',
      'amount': 5000,
      'currency': 'TZS',
      'method': 'clickpesa',
      'status': 'processing',
      'reference': 'PAY-3',
      'initiated_at': '2026-12-13T10:00:00Z',
    });
    await tester.pumpWidget(_wrap(
      delivery: _delivery(payments: [payment]),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.textContaining('Waiting for confirmation'), findsWidgets);
    expect(find.text('Check payment status'), findsOneWidget);
    expect(find.text('Pay TZS 5000'), findsNothing);
  });

  testWidgets('renders nothing when delivery is paid', (tester) async {
    await tester.pumpWidget(_wrap(
      delivery: _delivery(status: DeliveryStatus.paid),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment required'), findsNothing);
  });

  testWidgets('renders nothing when delivery is delivered', (tester) async {
    await tester.pumpWidget(_wrap(
      delivery: _delivery(status: DeliveryStatus.delivered),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment required'), findsNothing);
  });

  testWidgets('renders nothing when delivery is cancelled', (tester) async {
    await tester.pumpWidget(_wrap(
      delivery: _delivery(status: DeliveryStatus.cancelled),
      onRefresh: () async {},
    ));
    await tester.pumpAndSettle();

    expect(find.text('Payment required'), findsNothing);
  });

  testWidgets('shows only status check for a pending manual payment',
      (tester) async {
    final statusResult = Completer<Delivery?>();
    await tester.pumpWidget(_wrap(
      delivery: _delivery(manualPaymentPending: true),
      onRefresh: () async {},
      onCheckStatus: () => statusResult.future,
    ));
    await tester.pumpAndSettle();

    expect(find.text('Manual payment pending'), findsOneWidget);
    expect(find.text('Check payment status'), findsOneWidget);
    expect(find.text('Pay TZS 5000'), findsNothing);

    await tester.tap(find.text('Check payment status'));
    await tester.pump();
    expect(
      tester.widget<AppButton>(find.byType(AppButton)).isLoading,
      isTrue,
    );
    expect(find.text('Checking payment status...'), findsOneWidget);

    statusResult.complete(_delivery(manualPaymentPending: true));
    await tester.pumpAndSettle();
    expect(find.text('Payment is still awaiting manager approval.'),
        findsOneWidget);
  });
}
