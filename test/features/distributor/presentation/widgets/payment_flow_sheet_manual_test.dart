import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/core/errors/failure.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/models/auth/auth_user.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/payment.dart';
import 'package:ods_app/data/models/payment_method.dart' as pm;
import 'package:ods_app/data/repositories/payment_repository.dart';
import 'package:ods_app/features/distributor/presentation/providers/payment_flow_providers.dart';
import 'package:ods_app/features/distributor/presentation/widgets/payment_flow_sheet.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';
import 'package:ods_app/shared/providers/repository_providers.dart';

Delivery _delivery({double remainingBalance = 0}) => Delivery(
      id: 100,
      trackingId: 'ODS-TEST-1',
      distributorId: 42,
      serviceType: ServiceType.receive,
      status: DeliveryStatus.pending_payment,
      rawStatus: 'pending_payment',
      discountAmount: 0,
      currency: 'TZS',
      totalAmount: 5000,
      remainingBalance: remainingBalance,
    );

const _clickPesa = pm.PaymentMethod(
  id: 1,
  name: 'ClickPesa',
  slug: 'clickpesa',
  isSystem: true,
  isActive: true,
);

const _cash = pm.PaymentMethod(
  id: 2,
  name: 'Cash',
  slug: 'cash',
  isSystem: false,
  isActive: true,
);

const _bank = pm.PaymentMethod(
  id: 3,
  name: 'Bank Transfer',
  slug: 'bank_transfer',
  isSystem: false,
  isActive: true,
  paymentNumber: '0152444555',
  paymentName: 'ODS Ltd',
);

const _defaultMethods = [_clickPesa, _cash, _bank];

Payment _manualPayment({
  int id = 1,
  PaymentStatus status = PaymentStatus.pending,
}) {
  return Payment(
    id: id,
    deliveryId: 100,
    deliveryStatusRaw: 'pending_payment',
    stage: PaymentStage.full,
    amount: 5000,
    currency: 'TZS',
    method: PaymentMethod.manual,
    status: status,
    reference: 'PAY-MANUAL-1',
    initiatedBy: 42,
    initiatedAt: DateTime.now(),
    paymentMethodId: _bank.id,
    paymentMethodName: _bank.name,
    payerName: 'Juma Abdalla',
  );
}

class _FakePaymentRepo extends PaymentRepository {
  _FakePaymentRepo({this.manualResult}) : super(dio: Dio());
  final ApiResult<Payment>? manualResult;
  int manualCalls = 0;
  int? lastPaymentMethodId;
  double? lastAmount;
  String? lastPayerName;
  String? lastPaymentReference;

  @override
  Future<ApiResult<Payment>> manual({
    required int deliveryId,
    required int paymentMethodId,
    required double amount,
    required String payerName,
    String? paymentReference,
    PaymentStage stage = PaymentStage.full,
    String? notes,
  }) async {
    manualCalls++;
    lastPaymentMethodId = paymentMethodId;
    lastAmount = amount;
    lastPayerName = payerName;
    lastPaymentReference = paymentReference;
    return manualResult ?? ApiSuccess(_manualPayment());
  }
}

AuthUser _user() => AuthUser(
      id: 42,
      name: 'Test Distributor',
      email: 'dist@ods.test',
      phone: '0712345678',
      role: 'distributor',
      status: 'active',
      dispatcherEnabled: false,
      permissions: const [],
    );

Widget _host({
  required PaymentRepository repo,
  required void Function(bool?) onResult,
  List<pm.PaymentMethod> methods = _defaultMethods,
  Delivery? delivery,
}) {
  return ProviderScope(
    overrides: [
      paymentRepositoryProvider.overrideWithValue(repo),
      currentUserProvider.overrideWithValue(_user()),
      distributorPaymentMethodsProvider.overrideWith((ref) async => methods),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: ElevatedButton(
              onPressed: () async {
                final r = await PaymentFlowSheet.show(
                    context, delivery ?? _delivery());
                onResult(r);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _openSheet(WidgetTester tester) async {
  await tester.tap(find.text('Open'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _selectMethod(WidgetTester tester, String name) async {
  await tester.tap(find.text(name));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(AppConfig.initialize);

  testWidgets('idle shows USSD + branch sections when both kinds active',
      (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
    ));
    await _openSheet(tester);

    expect(find.text('Send USSD prompt'), findsOneWidget);
    expect(find.text('Pay at branch'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.text('Bank Transfer'), findsOneWidget);
  });

  testWidgets('hides USSD section when ClickPesa is inactive', (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
      methods: const [_cash, _bank],
    ));
    await _openSheet(tester);

    expect(find.text('Send USSD prompt'), findsNothing);
    expect(find.text('Pay at branch'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
  });

  testWidgets('hides branch section when no custom methods are active',
      (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
      methods: const [_clickPesa],
    ));
    await _openSheet(tester);

    expect(find.text('Send USSD prompt'), findsOneWidget);
    expect(find.text('Pay at branch'), findsNothing);
  });

  testWidgets('shows empty message when no payment methods are available',
      (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
      methods: const [],
    ));
    await _openSheet(tester);

    expect(find.text('Send USSD prompt'), findsNothing);
    expect(find.text('No payment methods available yet.'), findsOneWidget);
  });

  testWidgets('selecting a method reveals destination + proof form',
      (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
    ));
    await _openSheet(tester);

    // No form until a method is picked.
    expect(find.text('Record payment'), findsNothing);

    await _selectMethod(tester, 'Bank Transfer');

    // "Pay to" destination block renders the method's details.
    expect(find.text('PAY TO'), findsOneWidget);
    expect(find.text('0152444555'), findsOneWidget);
    expect(find.text('ODS Ltd'), findsOneWidget);

    expect(find.text('Amount paid'), findsOneWidget);
    expect(find.text('Payer name'), findsOneWidget);
    expect(
      find.text('Phone number or payment reference (optional)'),
      findsOneWidget,
    );
    expect(find.text('Record payment'), findsOneWidget);

    // Amount is pre-filled with the delivery total.
    final amountField = tester.widget<TextField>(
      find.widgetWithText(TextField, 'Amount paid'),
    );
    expect(amountField.controller?.text, '5000');
  });

  testWidgets('partial order defaults payment proof to remaining balance',
      (tester) async {
    await tester.pumpWidget(_host(
      repo: _FakePaymentRepo(),
      onResult: (_) {},
      delivery: _delivery(remainingBalance: 3000),
    ));
    await _openSheet(tester);
    await _selectMethod(tester, 'Bank Transfer');

    final amountField = tester.widget<TextField>(
      find.widgetWithText(TextField, 'Amount paid'),
    );
    expect(amountField.controller?.text, '3000');
  });

  testWidgets('record requires a payer name', (tester) async {
    final repo = _FakePaymentRepo();
    await tester.pumpWidget(_host(repo: repo, onResult: (_) {}));
    await _openSheet(tester);

    await _selectMethod(tester, 'Cash');
    await tester.ensureVisible(find.text('Record payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payment'));
    await tester.pump();

    expect(repo.manualCalls, 0);
    expect(find.textContaining('required'), findsOneWidget);
  });

  testWidgets('recording manual payment submits method + proof fields',
      (tester) async {
    final repo = _FakePaymentRepo();
    await tester.pumpWidget(_host(repo: repo, onResult: (_) {}));
    await _openSheet(tester);

    await _selectMethod(tester, 'Bank Transfer');

    await tester.enterText(
      find.widgetWithText(TextField, 'Payer name'),
      'Juma Abdalla',
    );
    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Phone number or payment reference (optional)',
      ),
      'TXN-9988',
    );

    await tester.ensureVisible(find.text('Record payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payment'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repo.manualCalls, 1);
    expect(repo.lastPaymentMethodId, _bank.id);
    expect(repo.lastAmount, 5000);
    expect(repo.lastPayerName, 'Juma Abdalla');
    expect(repo.lastPaymentReference, 'TXN-9988');
    expect(find.text('Awaiting approval'), findsOneWidget);
    expect(find.text('Check status'), findsOneWidget);
  });

  testWidgets('manual payment failure shows error state', (tester) async {
    final repo = _FakePaymentRepo(
      manualResult: const ApiFailure(
        Failure(
          type: FailureType.validation,
          message: 'A payment for this delivery is already pending.',
        ),
      ),
    );
    await tester.pumpWidget(_host(repo: repo, onResult: (_) {}));
    await _openSheet(tester);

    await _selectMethod(tester, 'Cash');
    await tester.enterText(
      find.widgetWithText(TextField, 'Payer name'),
      'Juma Abdalla',
    );
    await tester.ensureVisible(find.text('Record payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payment'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.textContaining('already pending'),
      findsOneWidget,
    );
  });

  testWidgets('close awaiting state returns null', (tester) async {
    bool? result;
    final repo = _FakePaymentRepo();
    await tester.pumpWidget(_host(repo: repo, onResult: (r) => result = r));
    await _openSheet(tester);

    await _selectMethod(tester, 'Cash');
    await tester.enterText(
      find.widgetWithText(TextField, 'Payer name'),
      'Juma Abdalla',
    );
    await tester.ensureVisible(find.text('Record payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payment'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.ensureVisible(find.text('Close'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Close'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(result, isNull); // Not `true` — delivery still pending
  });
}
