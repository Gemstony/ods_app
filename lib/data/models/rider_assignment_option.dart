import '../../core/utils/json_helpers.dart';

class RiderAssignmentOption {
  final int id;
  final String name;
  final String phone;

  const RiderAssignmentOption({
    required this.id,
    required this.name,
    required this.phone,
  });

  factory RiderAssignmentOption.fromJson(Map<String, dynamic> json) {
    return RiderAssignmentOption(
      id: asInt(json['id']),
      name: json['name'] as String,
      phone: json['phone'] as String? ?? '',
    );
  }
}
