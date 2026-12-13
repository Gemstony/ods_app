import 'package:ods_app/l10n/messages.dart';
import '../../core/utils/json_helpers.dart';

/// One pending manual payment as exposed by
/// `GET /manager/payments/pending` or `GET /owner/payments/pending`.
///
/// Wire shape mirrors `Manager\ManualPaymentController::index` /
/// `Owner\ManualPaymentController::index` items from Phase 13.7.
class ManagerManualPayment {
  final int id;
  final String reference;
  final double amount;
  final String currency;
  final String method; // 'cash' | 'manual'

  /// Catalogue entry the payer selected (e.g. "Bank Transfer") — the
  /// display name of the `payment_methods` row when one was chosen.
  final int? paymentMethodId;
  final String? paymentMethodName;

  /// Proof of payment — name on the receipt and optional transaction
  /// ID / sender phone — for the approver to cross-check.
  final String? payerName;
  final String? paymentReference;
  final String stage; // 'full' | 'ods_fee' | 'transport_fare'
  final String status; // 'pending'
  final DateTime? initiatedAt;
  final ManualPaymentDeliveryRef? delivery;
  final ManualPaymentUserRef? initiatedBy;

  const ManagerManualPayment({
    required this.id,
    required this.reference,
    required this.amount,
    required this.currency,
    required this.method,
    required this.stage,
    required this.status,
    this.paymentMethodId,
    this.paymentMethodName,
    this.payerName,
    this.paymentReference,
    this.initiatedAt,
    this.delivery,
    this.initiatedBy,
  });

  factory ManagerManualPayment.fromJson(Map<String, dynamic> json) {
    final rawDelivery = json['delivery'];
    final rawInitiator = json['initiated_by'];

    return ManagerManualPayment(
      id: asInt(json['id']),
      reference: (json['reference'] as String?) ?? '',
      amount: asDouble(json['amount'] ?? 0),
      currency: (json['currency'] as String?) ?? 'TZS',
      method: (json['method'] as String?) ?? 'cash',
      paymentMethodId: json['payment_method_id'] == null
          ? null
          : asInt(json['payment_method_id']),
      paymentMethodName: json['payment_method_name'] as String?,
      payerName: json['payer_name'] as String?,
      paymentReference: json['payment_reference'] as String?,
      stage: (json['stage'] as String?) ?? 'full',
      status: (json['status'] as String?) ?? 'pending',
      initiatedAt: parseDate(json['initiated_at']),
      delivery: rawDelivery is Map
          ? ManualPaymentDeliveryRef.fromJson(
              Map<String, dynamic>.from(rawDelivery),
            )
          : null,
      initiatedBy: rawInitiator is Map
          ? ManualPaymentUserRef.fromJson(
              Map<String, dynamic>.from(rawInitiator),
            )
          : null,
    );
  }

  // ─── Display helpers ────────────────────────────────────
  String get amountLabel => '$currency ${amount.toStringAsFixed(0)}';

  String get methodLabel =>
      paymentMethodName ??
      switch (method) {
        'cash' => messages.cash,
        'manual' => messages.manual,
        _ => method,
      };

  String get stageLabel => switch (stage) {
        'full' => messages.fullPayment,
        'ods_fee' => messages.odsFee,
        'transport_fare' => messages.transportFare,
        _ => stage,
      };
}

class ManualPaymentDeliveryRef {
  final int id;
  final String trackingId;
  final String serviceType;
  final String status;
  final double totalAmount;
  final double amountPaid;
  final double remainingBalance;

  const ManualPaymentDeliveryRef({
    required this.id,
    required this.trackingId,
    required this.serviceType,
    required this.status,
    this.totalAmount = 0,
    this.amountPaid = 0,
    this.remainingBalance = 0,
  });

  factory ManualPaymentDeliveryRef.fromJson(Map<String, dynamic> json) =>
      ManualPaymentDeliveryRef(
        id: asInt(json['id']),
        trackingId: (json['tracking_id'] as String?) ?? '',
        serviceType: (json['service_type'] as String?) ?? 'receive',
        status: (json['status'] as String?) ?? 'pending_payment',
        totalAmount: asDouble(json['total_amount'] ?? 0),
        amountPaid: asDouble(json['amount_paid'] ?? 0),
        remainingBalance: asDouble(json['remaining_balance'] ?? 0),
      );
}

class ManualPaymentUserRef {
  final int id;
  final String? _name;
  String get name => _name ?? messages.unknown;

  const ManualPaymentUserRef({required this.id, required String? name})
      : _name = name;

  factory ManualPaymentUserRef.fromJson(Map<String, dynamic> json) =>
      ManualPaymentUserRef(
        id: asInt(json['id']),
        name: json['name'] as String?,
      );
}
