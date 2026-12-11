import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../widgets/app_button.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({
    required this.onOwnerSignIn,
    required this.onCheckAgain,
    super.key,
  });

  final VoidCallback onOwnerSignIn;
  final VoidCallback onCheckAgain;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.screenH),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 104,
                        height: 104,
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.construction_rounded,
                          size: 48,
                          color: AppColors.warning,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        context.l10n.odsIsUnderMaintenance,
                        textAlign: TextAlign.center,
                        style: text.headlineSmall?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        context.l10n.maintenanceExplanation,
                        textAlign: TextAlign.center,
                        style: text.bodyLarge?.copyWith(
                          color: AppColors.onSurfaceMuted,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppButton(
                        label: context.l10n.checkAgain,
                        onPressed: onCheckAgain,
                        variant: AppButtonVariant.text,
                        icon: Icons.refresh_rounded,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.xs,
              right: AppSpacing.xs,
              child: TextButton(
                onPressed: onOwnerSignIn,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.onSurfaceMuted,
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  textStyle: Theme.of(context).textTheme.labelSmall,
                ),
                child: Text(context.l10n.ownerSignIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
