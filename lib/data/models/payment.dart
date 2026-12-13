import 'package:ods_app/l10n/messages.dart';
import '../../core/utils/json_helpers.dart';
import 'payment_method.dart' as pm;

/// Which stage of a payment this record represents.
enum PaymentStage {
  full,
  ods_fee,
  transport_fare;

  static PaymentStage fromString(String value) {
    return PaymentStage.values.firstWhere(
      (s) => s.name == value,
      orElse: () => PaymentStage.full,
    );
  }

  bool get isRegionalStage => this != PaymentStage.full;

  String get displayLabel => switch (this) {
        PaymentStage.full => messages.fullPayment,
        PaymentStage.ods_fee => messages.odsDeliveryFee,
        PaymentStage.transport_fare => messages.transportFare,
      };
}

enum PaymentMethod {
  clickpesa,
  cash,
  manual;

  static PaymentMethod fromString(String value) {
    return PaymentMethod.values.firstWhere(
      (m) => m.name == value,
      orElse: () => PaymentMethod.clickpesa,
    );
  }

  String get displayLabel => switch (this) {
        PaymentMethod.clickpesa => messages.clickpesa,
        PaymentMethod.cash => messages.cash,
        PaymentMethod.manual => messages.manual,
      };
}

enum PaymentStatus {
  pending,
  processing,
  completed,
  failed,
  cancelled,
  refunded,
  expired,
  unknown;

  static PaymentStatus fromString(String value) {
    if (value == 'approved') return PaymentStatus.completed;
    if (value == 'rejected') return PaymentStatus.failed;
    return PaymentStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => PaymentStatus.unknown,
    );
  }

  bool get isTerminal =>
      this == completed ||
      this == failed ||
      this == cancelled ||
      this == refunded ||
      this == expired;

  bool get isSuccess => this == completed;
  bool get isInFlight => this == pending || this == processing;

  String get displayLabel => switch (this) {
        PaymentStatus.pending => messages.pending,
        PaymentStatus.processing => messages.processing,
        PaymentStatus.completed => messages.completed,
        PaymentStatus.failed => messages.failed,
        PaymentStatus.cancelled => messages.cancelled,
        PaymentStatus.refunded => messages.refunded,
        PaymentStatus.expired => messages.expired,
        PaymentStatus.unknown => messages.unknown,
      };
}

/// USSD-side info carried only by the `POST /distributor/payments/initiate`
/// response (`PaymentController::paymentPayload(..., includeUssd: true)`).
///
/// Null on `show` / `refresh` responses — those reflect state, not the
/// initial prompt.
class PaymentUssd {
  final String providerStatus;
  final String message;

  const PaymentUssd({required this.providerStatus, required this.message});

  factory PaymentUssd.fromJson(Map<String, dynamic> json) => PaymentUssd(
        providerStatus: (json['provider_status'] as String?) ?? 'PENDING',
        message: (json['message'] as String?) ?? '',
      );

  Map<String, dynamic> toJson() => {
        'provider_status': providerStatus,
        'message': message,
      };
}

/// A single payment attempt (or its result).
class Payment {
  final int id;
  final int deliveryId;

  /// Status of the parent delivery at the moment this payment row was
  /// serialized. Null if the delivery relation wasn't loaded (rare).
  /// Useful for the client to short-circuit polling if the delivery is
  /// already `paid` (e.g., webhook arrived before we started polling).
  final String? deliveryStatusRaw;

  final PaymentStage stage;
  final double amount;
  final String currency;
  final PaymentMethod method;

  /// Catalogue entry chosen for manual payments (Cash, Bank Transfer,
  /// Lipa Namba, …). Null for ClickPesa and legacy records.
  final int? paymentMethodId;
  final String? paymentMethodName;

  /// The full catalogue entry when the backend embeds it (e.g. inside a
  /// serialized delivery). Carries the destination details — payment
  /// number / registered name — that flat id/name fields don't.
  final pm.PaymentMethod? paymentMethod;

  /// Proof of payment recorded for manual payments — the name on the
  /// receipt and an optional transaction ID / sender phone.
  final String? payerName;
  final String? paymentReference;
  final PaymentStatus status;
  final String reference;
  final String? providerReference;
  final int initiatedBy;
  final DateTime initiatedAt;
  final DateTime? paidAt;
  final DateTime? failedAt;
  final DateTime? expiresAt;
  final String? failureReason;
  final Map<String, dynamic>? metadata;
  final PaymentUssd? ussd;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Payment({
    required this.id,
    required this.deliveryId,
    required this.stage,
    required this.amount,
    required this.currency,
    required this.method,
    required this.status,
    this.paymentMethodId,
    this.paymentMethodName,
    this.paymentMethod,
    this.payerName,
    this.paymentReference,
    required this.reference,
    required this.initiatedBy,
    required this.initiatedAt,
    this.deliveryStatusRaw,
    this.providerReference,
    this.paidAt,
    this.failedAt,
    this.expiresAt,
    this.failureReason,
    this.metadata,
    this.ussd,
    this.createdAt,
    this.updatedAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    final rawUssd = json['ussd'];
    final rawMethod = json['payment_method'];
    return Payment(
      id: asInt(json['id']),
      deliveryId: asInt(json['delivery_id']),
      deliveryStatusRaw: json['delivery_status'] as String?,
      stage: PaymentStage.fromString(json['stage'] as String),
      amount: asDouble(json['amount']),
      currency: json['currency'] as String? ?? 'TZS',
      method: PaymentMethod.fromString(json['method'] as String),
      paymentMethodId: json['payment_method_id'] == null
          ? null
          : asInt(json['payment_method_id']),
      paymentMethodName: json['payment_method_name'] as String?,
      paymentMethod: rawMethod is Map
          ? pm.PaymentMethod.fromJson(Map<String, dynamic>.from(rawMethod))
          : null,
      payerName: json['payer_name'] as String?,
      paymentReference: json['payment_reference'] as String?,
      status: PaymentStatus.fromString(json['status'] as String),
      reference: json['reference'] as String,
      providerReference: json['provider_reference'] as String?,
      // Defensive: some payloads (e.g. manual payment responses) may
      // omit `initiated_by`. `asInt(null)` would throw FormatException.
      initiatedBy:
          json['initiated_by'] == null ? 0 : asInt(json['initiated_by']),
      initiatedAt: parseDate(json['initiated_at']) ?? DateTime.now(),
      paidAt: parseDate(json['paid_at']),
      failedAt: parseDate(json['failed_at']),
      expiresAt: parseDate(json['expires_at']),
      failureReason:
          (json['rejection_reason'] ?? json['failure_reason']) as String?,
      metadata: asMap(json['metadata']),
      ussd: rawUssd is Map
          ? PaymentUssd.fromJson(Map<String, dynamic>.from(rawUssd))
          : null,
      createdAt: parseDate(json['created_at']),
      updatedAt: parseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'delivery_id': deliveryId,
        'delivery_status': deliveryStatusRaw,
        'stage': stage.name,
        'amount': amount,
        'currency': currency,
        'method': method.name,
        'payment_method_id': paymentMethodId,
        'payment_method_name': paymentMethodName,
        'payment_method': paymentMethod?.toJson(),
        'payer_name': payerName,
        'payment_reference': paymentReference,
        'status': status.name,
        'reference': reference,
        'provider_reference': providerReference,
        'initiated_by': initiatedBy,
        'initiated_at': initiatedAt.toIso8601String(),
        'paid_at': paidAt?.toIso8601String(),
        'failed_at': failedAt?.toIso8601String(),
        'expires_at': expiresAt?.toIso8601String(),
        'failure_reason': failureReason,
        'metadata': metadata,
        'ussd': ussd?.toJson(),
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  // ─── State helpers ───────────────────────────────────────
  bool get isCompleted => status.isSuccess;
  bool get isPending => status.isInFlight;
  bool get isFailed => status == PaymentStatus.failed;
  bool get isRefunded => status == PaymentStatus.refunded;
  bool get isRegionalStage => stage.isRegionalStage;
  bool get isTerminal => status.isTerminal;

  // ─── Display ─────────────────────────────────────────────
  String get amountLabel => '$currency ${amount.toStringAsFixed(0)}';
  String get stageLabel => stage.displayLabel;
  String get statusLabel => status.displayLabel;
  String get methodLabel => paymentMethodName ?? method.displayLabel;
}
