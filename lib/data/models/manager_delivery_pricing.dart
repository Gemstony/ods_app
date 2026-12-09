import '../../core/utils/json_helpers.dart';

/// The local and regional pricing fields exposed to a Manager.
class ManagerDeliveryPricing {
  final double localRatePerKm;
  final double localMinimumFee;
  final int localRoundingIncrement;
  final double regionalBaseFee;
  final double regionalMinimumFee;
  final int regionalRoundingIncrement;

  const ManagerDeliveryPricing({
    required this.localRatePerKm,
    required this.localMinimumFee,
    required this.localRoundingIncrement,
    required this.regionalBaseFee,
    required this.regionalMinimumFee,
    required this.regionalRoundingIncrement,
  });

  factory ManagerDeliveryPricing.fromJson(Map<String, dynamic> json) {
    return ManagerDeliveryPricing(
      localRatePerKm: asDouble(json['local_rate_per_km']),
      localMinimumFee: asDouble(json['local_minimum_fee']),
      localRoundingIncrement: asInt(json['local_rounding_increment']),
      regionalBaseFee: asDouble(json['regional_base_fee']),
      regionalMinimumFee: asDouble(json['regional_minimum_fee']),
      regionalRoundingIncrement: asInt(json['regional_rounding_increment']),
    );
  }

  Map<String, dynamic> toUpdatePayload() => {
        'local_rate_per_km': localRatePerKm,
        'local_minimum_fee': localMinimumFee,
        'local_rounding_increment': localRoundingIncrement,
        'regional_base_fee': regionalBaseFee,
        'regional_minimum_fee': regionalMinimumFee,
        'regional_rounding_increment': regionalRoundingIncrement,
      };
}
