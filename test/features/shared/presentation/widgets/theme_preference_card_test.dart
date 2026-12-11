import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/theme/app_colors.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/local/secure_storage.dart';
import 'package:ods_app/features/shared/presentation/widgets/theme_preference_card.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';
import 'package:ods_app/shared/providers/theme_provider.dart';

class _ThemeHost extends ConsumerWidget {
  const _ThemeHost();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final lightTheme = AppTheme.light;
    final darkTheme = AppTheme.dark;
    AppColors.setBrightness(
      mode == ThemeMode.dark ? Brightness.dark : Brightness.light,
    );

    return MaterialApp(
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: mode,
      home: const Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: ThemePreferenceCard(),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('lets a user switch between all three appearance modes',
      (tester) async {
    final storage = InMemorySecureStorage();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
        ],
        child: const _ThemeHost(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(Theme.of(tester.element(find.text('Appearance'))).brightness,
        Brightness.light);

    await tester.tap(find.byTooltip('Choose appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark').last);
    await tester.pumpAndSettle();

    expect(await storage.read('ods_theme_mode'), 'dark');
    expect(Theme.of(tester.element(find.text('Appearance'))).brightness,
        Brightness.dark);
    expect(AppColors.surface, const Color(0xFF101A14));

    await tester.tap(find.byTooltip('Choose appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System Default').last);
    await tester.pumpAndSettle();

    expect(await storage.read('ods_theme_mode'), 'system');
    expect(find.text('System Default'), findsOneWidget);
  });
}
