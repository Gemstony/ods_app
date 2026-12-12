import '../../core/utils/json_helpers.dart' as jh;

/// A payment method offered when recording a payment.
///
/// Mirrors `App\Models\PaymentMethod`. Two groups share one catalogue:
///
///   - System methods (`isSystem`) back platform integrations — currently
///     only ClickPesa for online USSD-push payments. They can be toggled
///     on/off but never deleted or renamed through the API.
///
///   - Custom methods are fully owner-managed offline options (Cash,
///     Bank Transfer, Lipa Namba, …).
///
/// [slug] is the stable machine identifier assigned at creation — it never
/// changes, so payments can safely reference it.
///
/// [paymentNumber] / [paymentName] are the destination details shown to the
/// payer when recording a payment — e.g. the Lipa Namba, bank account, or
/// phone number and the name it is registered to. Either may be null.
class PaymentMethod {
  final int id;
  final String name;
  final String slug;
  final String? description;
  final String? paymentNumber;
  final String? paymentName;
  final bool isSystem;
  final bool isActive;
  final int sortOrder;
  final DateTime? updatedAt;

  const PaymentMethod({
    required this.id,
    required this.name,
    required this.slug,
    required this.isSystem,
    required this.isActive,
    this.description,
    this.paymentNumber,
    this.paymentName,
    this.sortOrder = 0,
    this.updatedAt,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: jh.asInt(json['id'] ?? 0),
      name: json['name'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      paymentNumber: json['payment_number'] as String?,
      paymentName: json['payment_name'] as String?,
      isSystem: jh.asBool(json['is_system']),
      isActive: jh.asBool(json['is_active']),
      sortOrder: json['sort_order'] == null ? 0 : jh.asInt(json['sort_order']),
      updatedAt: jh.parseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'description': description,
        'payment_number': paymentNumber,
        'payment_name': paymentName,
        'is_system': isSystem,
        'is_active': isActive,
        'sort_order': sortOrder,
        'updated_at': updatedAt?.toIso8601String(),
      };
}
