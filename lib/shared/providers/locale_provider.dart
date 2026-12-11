import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/secure_storage.dart';
import 'auth_provider.dart';

final localeProvider = StateNotifierProvider<LocalePreference, Locale>((ref) {
  return LocalePreference(ref.watch(secureStorageProvider));
});

class LocalePreference extends StateNotifier<Locale> {
  LocalePreference(this._storage, {Locale? initialLocale})
      : super(initialLocale ?? const Locale('sw')) {
    if (initialLocale == null) _restore();
  }

  static const _key = 'ods_language';
  final SecureStorageInterface _storage;
  bool _selected = false;
  Future<void> _pending = Future.value();

  static Future<Locale> readSaved(SecureStorageInterface storage) async {
    try {
      if (await storage.read(_key) == 'en') return const Locale('en');
    } catch (_) {
      // Storage can be unavailable before a device is unlocked.
    }
    return const Locale('sw');
  }

  Future<void> _restore() async {
    final saved = await readSaved(_storage);
    if (mounted && !_selected && saved != state) state = saved;
  }

  Future<void> select(Locale locale) {
    _selected = true;
    state = locale;
    // Preserve selection order even when the device writes slowly.
    return _pending = _pending.then((_) async {
      try {
        await _storage.write(_key, locale.languageCode);
      } catch (_) {
        // Keep the choice for this session.
      }
    });
  }
}
