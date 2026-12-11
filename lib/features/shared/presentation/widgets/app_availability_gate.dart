import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/providers/app_availability_provider.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../screens/app_update_required_screen.dart';
import '../screens/maintenance_screen.dart';

class AppAvailabilityGate extends ConsumerStatefulWidget {
  const AppAvailabilityGate({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppAvailabilityGate> createState() =>
      _AppAvailabilityGateState();
}

class _AppAvailabilityGateState extends ConsumerState<AppAvailabilityGate> {
  bool _ownerSignInRequested = false;
  AppAvailabilitySettings? _lastSettings;

  @override
  Widget build(BuildContext context) {
    ref.listen(sessionProvider, (previous, next) {
      final signedOutFromOwner = previous?.valueOrNull?.user.isOwner == true &&
          next.hasValue &&
          next.valueOrNull == null;
      if (signedOutFromOwner && _ownerSignInRequested) {
        setState(() => _ownerSignInRequested = false);
      }
    });
    ref.listen(appAvailabilitySettingsProvider, (previous, next) {
      final settingsReloadedDuringOwnerSignIn = _ownerSignInRequested &&
          next.hasValue &&
          ref.read(sessionProvider).valueOrNull == null;
      if (settingsReloadedDuringOwnerSignIn) {
        setState(() => _ownerSignInRequested = false);
      }
    });

    final session = ref.watch(sessionProvider);
    if (session.isLoading) return widget.child;

    final user = session.valueOrNull?.user;
    if (user?.isOwner == true) return widget.child;

    final settingsAsync = ref.watch(appAvailabilitySettingsProvider);
    final settings = settingsAsync.valueOrNull;
    if (settings != null) _lastSettings = settings;
    final effectiveSettings = settings ?? _lastSettings;
    if (effectiveSettings == null) return widget.child;

    if (user == null && _ownerSignInRequested) return widget.child;

    if (effectiveSettings.maintenanceMode) {
      return MaintenanceScreen(
        onOwnerSignIn: () => setState(() => _ownerSignInRequested = true),
        onCheckAgain: () => ref.invalidate(appAvailabilitySettingsProvider),
      );
    }

    if (effectiveSettings.requiresUpdate) {
      return AppUpdateRequiredScreen(
        minimumVersion: effectiveSettings.minimumVersion,
        playStoreUrl: effectiveSettings.playStoreUrl,
        onOwnerSignIn: () => setState(() => _ownerSignInRequested = true),
      );
    }

    return widget.child;
  }
}
