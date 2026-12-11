import 'package:flutter/material.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'data/local/secure_storage.dart';
import 'shared/providers/locale_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize();
  // Restore before the first frame so returning users see their chosen
  // language even during the splash screen.
  final storage = SecureStorage();
  final locale = await LocalePreference.readSaved(storage);
  runApp(OdsApp(overrides: [
    localeProvider.overrideWith(
      (ref) => LocalePreference(storage, initialLocale: locale),
    ),
  ]));
}
