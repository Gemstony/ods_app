import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/theme/app_theme.dart';
import 'package:ods_app/data/local/secure_storage.dart';
import 'package:ods_app/data/models/auth/auth_user.dart';
import 'package:ods_app/features/owner/presentation/screens/owner_profile_screen.dart';
import 'package:ods_app/shared/providers/auth_provider.dart';

AuthUser _owner() => AuthUser(
      id: 7,
      name: 'Alex Owner',
      email: 'alex.owner@ods.test',
      phone: '0712345678',
      role: 'owner',
      status: 'active',
      emailVerifiedAt: DateTime(2025, 1, 10),
      createdAt: DateTime(2024, 11, 5),
      dispatcherEnabled: false,
      permissions: const [],
    );

void main() {
  testWidgets('shows owner details and shared account actions', (tester) async {
    final user = _owner();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(user),
          secureStorageProvider.overrideWithValue(InMemorySecureStorage()),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const OwnerProfileScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My profile'), findsOneWidget);
    expect(find.text(user.name), findsOneWidget);
    expect(find.text(user.email), findsOneWidget);
    expect(find.text(user.phone), findsOneWidget);
    expect(find.text('#${user.id}'), findsOneWidget);
    expect(find.text('Owner'), findsNWidgets(2));
    expect(find.text('Edit profile'), findsOneWidget);
    expect(find.text('Change password'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
  });
}
