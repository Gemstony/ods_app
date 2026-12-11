import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/secure_storage.dart';
import 'auth_provider.dart';

const _themePreferenceStorageKey = 'ods_theme_mode';

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.read(secureStorageProvider));
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._storage) : super(ThemeMode.light) {
    _restorePreference();
  }

  final SecureStorageInterface _storage;
  bool _wasChangedByUser = false;

  Future<void> setThemeMode(ThemeMode mode) async {
    _wasChangedByUser = true;
    state = mode;
    try {
      await _storage.write(_themePreferenceStorageKey, mode.name);
    } catch (_) {
      // Keep the selected mode for this session if storage is unavailable.
    }
  }

  Future<void> _restorePreference() async {
    try {
      final saved = await _storage.read(_themePreferenceStorageKey);
      if (_wasChangedByUser || saved == null) return;

      state = ThemeMode.values.firstWhere(
        (mode) => mode.name == saved,
        orElse: () => ThemeMode.light,
      );
    } catch (_) {
      // The current light default remains usable if storage cannot be read.
    }
  }
}
