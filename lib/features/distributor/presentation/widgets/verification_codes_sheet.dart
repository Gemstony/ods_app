import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/verification_issue_result.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';

/// Distributor-only sheet to issue (or re-issue) verification codes for
/// a delivery (Phase 12.3).
///
/// Codes are issued once and then loaded from the server's encrypted storage
/// so the Distributor can view or copy them after refreshing the delivery.
class VerificationCodesSheet extends ConsumerStatefulWidget {
  final Delivery delivery;
  final VerificationIssueResult? initialResult;
  final ValueChanged<VerificationIssueResult>? onGenerated;

  const VerificationCodesSheet({
    super.key,
    required this.delivery,
    this.initialResult,
    this.onGenerated,
  });

  static Future<VerificationIssueResult?> show(
    BuildContext context,
    Delivery delivery, {
    VerificationIssueResult? initialResult,
    ValueChanged<VerificationIssueResult>? onGenerated,
  }) {
    return showModalBottomSheet<VerificationIssueResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => VerificationCodesSheet(
        delivery: delivery,
        initialResult: initialResult,
        onGenerated: onGenerated,
      ),
    );
  }

  @override
  ConsumerState<VerificationCodesSheet> createState() =>
      _VerificationCodesSheetState();
}

class _VerificationCodesSheetState
    extends ConsumerState<VerificationCodesSheet> {
  bool _loading = true;
  String? _error;
  VerificationIssueResult? _result;

  @override
  void initState() {
    super.initState();
    final existingResult = widget.initialResult;
    if (existingResult != null) {
      _result = existingResult;
      _loading = false;
    } else {
      _load();
    }
  }

  Future<void> _load() async {
    final repo = ref.read(deliveryRepositoryProvider);
    final result = await repo.issueVerificationCodes(widget.delivery.id);
    if (!mounted) return;
    result.fold(
      onSuccess: (r) {
        setState(() {
          _result = r;
          _loading = false;
        });
        widget.onGenerated?.call(r);
      },
      onFailure: (f) => setState(() {
        _error = f.message;
        _loading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) => ConstrainedBox(
            constraints: BoxConstraints(maxHeight: constraints.maxHeight),
            child: Material(
              color: AppColors.card,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.verificationCodes,
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.delivery.trackingId,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_loading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (_error != null)
                      _ErrorBlock(
                        message: _error!,
                        onClose: () => Navigator.of(context).pop(),
                      )
                    else if (_result != null)
                      VerificationCodesDisplay(result: _result!),
                    const SizedBox(height: AppSpacing.md),
                    if (!_loading && _error == null)
                      AppButton(
                        label: context.l10n.doneIHaveSavedTheCodes,
                        onPressed: () => Navigator.of(context).pop(_result),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VerificationCodesDisplay extends StatelessWidget {
  final VerificationIssueResult result;
  const VerificationCodesDisplay({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CodeCard(
          label: context.l10n.distributorCode,
          code: result.distributorCode,
          hint: context.l10n.giveToTheRiderOrReceiverAtPickup,
          color: AppColors.primary,
        ),
        const SizedBox(height: AppSpacing.sm),
        _CodeCard(
          label: context.l10n.recipientCode,
          code: result.recipientCode,
          hint: context.l10n.giveToTheRecipientAtDeliveryHandover,
          color: AppColors.info,
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: AppColors.warningSurface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(color: AppColors.warning),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: AppColors.warning,
                size: 18,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  result.warning ??
                      context.l10n.codesAreEncryptedOnTheServerAndRemainAvailable,
                  style: text.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CodeCard extends StatelessWidget {
  final String label;
  final IssuedCode code;
  final String hint;
  final Color color;
  const _CodeCard({
    required this.label,
    required this.code,
    required this.hint,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  code.expiryLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  code.code,
                  style: text.headlineMedium?.copyWith(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w800,
                    letterSpacing: 6,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy_rounded),
                tooltip: context.l10n.copy,
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: code.code));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(content: Text(context.l10n.copied(label))),
                      );
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            hint,
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurfaceMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBlock extends StatelessWidget {
  final String message;
  final VoidCallback onClose;
  const _ErrorBlock({required this.message, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.errorSurface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.error,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: context.l10n.close,
          onPressed: onClose,
          variant: AppButtonVariant.secondary,
        ),
      ],
    );
  }
}
