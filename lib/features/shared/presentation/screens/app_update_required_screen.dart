import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../widgets/app_button.dart';

class AppUpdateRequiredScreen extends StatelessWidget {
  const AppUpdateRequiredScreen({
    required this.minimumVersion,
    required this.playStoreUrl,
    required this.onOwnerSignIn,
    super.key,
  });

  final String minimumVersion;
  final String playStoreUrl;
  final VoidCallback onOwnerSignIn;

  Future<void> _openPlayStore(BuildContext context) async {
    final uri = Uri.tryParse(playStoreUrl);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'play.google.com' ||
        uri.path != '/store/apps/details' ||
        uri.queryParameters['id']?.isNotEmpty != true) {
      _showLinkError(context);
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && context.mounted) _showLinkError(context);
    } catch (_) {
      if (context.mounted) _showLinkError(context);
    }
  }

  void _showLinkError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            context.l10n.thePlayStoreLinkIsUnavailableContactTheAdministrator),
      ),
    );
  }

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
                          color: AppColors.primary.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.system_update_rounded,
                          size: 48,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        context.l10n.updateRequired,
                        textAlign: TextAlign.center,
                        style: text.headlineSmall?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        context.l10n.installVersionOrLaterToContinueUsingOds(minimumVersion),
                        textAlign: TextAlign.center,
                        style: text.bodyLarge?.copyWith(
                          color: AppColors.onSurfaceMuted,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppButton(
                        label: context.l10n.updateOnGooglePlay,
                        onPressed: () => _openPlayStore(context),
                        icon: Icons.shop_rounded,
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
