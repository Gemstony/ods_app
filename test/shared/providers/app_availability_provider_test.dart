import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/config/app_config.dart';
import 'package:ods_app/shared/providers/app_availability_provider.dart';

void main() {
  test('parses public app settings and requires a newer version', () {
    final settings = AppAvailabilitySettings.fromPublicRows([
      {'key': 'app.min_supported_version', 'value': '0.2.0'},
      {
        'key': 'app.play_store_url',
        'value':
            'https://play.google.com/store/apps/details?id=com.ods.ods_app',
      },
      {'key': 'app.maintenance_mode', 'value': true},
    ]);

    expect(settings.minimumVersion, '0.2.0');
    expect(settings.playStoreUrl, contains('play.google.com'));
    expect(settings.maintenanceMode, isTrue);
    expect(settings.requiresUpdate, isTrue);
  });

  test('falls back safely when the public version is malformed', () {
    final settings = AppAvailabilitySettings.fromPublicRows([
      {'key': 'app.min_supported_version', 'value': 'not-a-version'},
    ]);

    expect(settings.minimumVersion, AppConfig.appVersion);
    expect(settings.requiresUpdate, isFalse);
  });
}
