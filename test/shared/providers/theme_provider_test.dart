import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/data/local/secure_storage.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';
import 'package:ods_app/shared/providers/theme_provider.dart';

void main() {
  test('defaults to Light and persists a selected mode', () async {
    final storage = InMemorySecureStorage();
    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(storage),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(themeModeProvider), ThemeMode.light);

    await container
        .read(themeModeProvider.notifier)
        .setThemeMode(ThemeMode.dark);

    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(await storage.read('ods_theme_mode'), 'dark');
  });

  test('restores the saved mode on startup', () async {
    final storage = InMemorySecureStorage();
    await storage.write('ods_theme_mode', 'system');
    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(storage),
      ],
    );
    addTearDown(container.dispose);

    final restored = Completer<void>();
    final subscription = container.listen<ThemeMode>(
      themeModeProvider,
      (_, mode) {
        if (mode == ThemeMode.system && !restored.isCompleted) {
          restored.complete();
        }
      },
    );
    addTearDown(subscription.close);

    await restored.future.timeout(const Duration(seconds: 1));

    expect(container.read(themeModeProvider), ThemeMode.system);
  });
}
