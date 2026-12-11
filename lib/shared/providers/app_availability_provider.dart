import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';

final appAvailabilitySettingsProvider =
    FutureProvider<AppAvailabilitySettings>((ref) async {
  final response = await ApiClient.instance.dio
      .get<Map<String, dynamic>>(ApiEndpoints.publicSettings);
  final rows = response.data?['data'];
  if (rows is! List) {
    throw const FormatException('Public app settings were not returned.');
  }

  return AppAvailabilitySettings.fromPublicRows(rows);
});

class AppAvailabilitySettings {
  const AppAvailabilitySettings({
    required this.minimumVersion,
    required this.playStoreUrl,
    required this.maintenanceMode,
  });

  final String minimumVersion;
  final String playStoreUrl;
  final bool maintenanceMode;

  factory AppAvailabilitySettings.fromPublicRows(List<dynamic> rows) {
    final values = <String, dynamic>{};
    for (final row in rows) {
      if (row is Map<String, dynamic> && row['key'] is String) {
        values[row['key'] as String] = row['value'];
      }
    }

    final minimumVersion = values['app.min_supported_version'];
    final playStoreUrl = values['app.play_store_url'];
    return AppAvailabilitySettings(
      minimumVersion: minimumVersion is String && _isVersion(minimumVersion)
          ? minimumVersion
          : AppConfig.appVersion,
      playStoreUrl: playStoreUrl is String ? playStoreUrl : '',
      maintenanceMode: values['app.maintenance_mode'] == true,
    );
  }

  bool get requiresUpdate =>
      _compareVersions(AppConfig.appVersion, minimumVersion) < 0;

  static bool _isVersion(String value) =>
      RegExp(r'^\d+\.\d+\.\d+$').hasMatch(value);

  static int _compareVersions(String left, String right) {
    final leftParts = left.split('.').map(int.parse).toList();
    final rightParts = right.split('.').map(int.parse).toList();

    for (var index = 0; index < 3; index++) {
      final comparison = leftParts[index].compareTo(rightParts[index]);
      if (comparison != 0) return comparison;
    }
    return 0;
  }
}
