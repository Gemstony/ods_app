import 'package:ods_app/l10n/messages.dart';
import '../../core/utils/json_helpers.dart';

/// Response shape of `POST /distributor/deliveries/{id}/verification/issue`.
///
/// The API stores encrypted codes so the distributor can retrieve them again
/// from the delivery details screen until they expire.
class VerificationIssueResult {
  final int deliveryId;
  final String trackingId;
  final IssuedCode distributorCode;
  final IssuedCode recipientCode;
  final String? warning;

  const VerificationIssueResult({
    required this.deliveryId,
    required this.trackingId,
    required this.distributorCode,
    required this.recipientCode,
    this.warning,
  });

  factory VerificationIssueResult.fromJson(Map<String, dynamic> json) {
    final rawCodes = json['codes'];
    final codes =
        rawCodes is Map<String, dynamic> ? rawCodes : <String, dynamic>{};

    return VerificationIssueResult(
      deliveryId: asInt(json['delivery_id']),
      trackingId: (json['tracking_id'] as String?) ?? '',
      distributorCode: IssuedCode.fromJson(
        asMap(codes['distributor']) ?? const {},
      ),
      recipientCode: IssuedCode.fromJson(
        asMap(codes['recipient']) ?? const {},
      ),
      warning: json['warning'] as String?,
    );
  }
}

/// Database-backed lookup result for a delivery's latest verification codes.
class VerificationCodesSnapshot {
  final bool hasCodes;
  final bool requiresReplacement;
  final VerificationIssueResult? result;

  const VerificationCodesSnapshot({
    required this.hasCodes,
    required this.requiresReplacement,
    required this.result,
  });

  factory VerificationCodesSnapshot.fromJson(Map<String, dynamic> json) {
    final apiHasCodes = json['has_codes'] == true;
    final candidate =
        apiHasCodes ? VerificationIssueResult.fromJson(json) : null;
    final hasCodes = candidate != null &&
        candidate.distributorCode.code.isNotEmpty &&
        candidate.recipientCode.code.isNotEmpty;

    return VerificationCodesSnapshot(
      hasCodes: hasCodes,
      requiresReplacement:
          json['requires_replacement'] == true || (apiHasCodes && !hasCodes),
      result: hasCodes ? candidate : null,
    );
  }
}

/// Manager-facing read-only lookup for the pickup verification code.
///
/// The API intentionally excludes the recipient code from this response.
class ManagerVerificationCodeSnapshot {
  final bool hasCode;
  final bool requiresReplacement;
  final IssuedCode? managerCode;

  const ManagerVerificationCodeSnapshot({
    required this.hasCode,
    required this.requiresReplacement,
    required this.managerCode,
  });

  factory ManagerVerificationCodeSnapshot.fromJson(
    Map<String, dynamic> json,
  ) {
    final apiHasCode = json['has_code'] == true;
    final rawCode = asMap(json['manager_code']);
    final candidate =
        apiHasCode && rawCode != null ? IssuedCode.fromJson(rawCode) : null;
    final hasCode = candidate != null && candidate.code.isNotEmpty;

    return ManagerVerificationCodeSnapshot(
      hasCode: hasCode,
      requiresReplacement:
          json['requires_replacement'] == true || (apiHasCode && !hasCode),
      managerCode: hasCode ? candidate : null,
    );
  }
}

/// One issued code with its expiry timestamp.
class IssuedCode {
  final String code;
  final DateTime? expiresAt;

  const IssuedCode({required this.code, this.expiresAt});

  factory IssuedCode.fromJson(Map<String, dynamic> json) => IssuedCode(
        code: (json['code'] as String?) ?? '',
        expiresAt: parseDate(json['expires_at']),
      );

  String get expiryLabel {
    final at = expiresAt;
    if (at == null) return messages.noExpirySet;
    final diff = at.difference(DateTime.now());
    if (diff.inHours <= 0) return messages.expiresSoon;
    if (diff.inHours < 24) return messages.expiresInH(diff.inHours);
    return messages.expiresInD(diff.inDays);
  }
}
