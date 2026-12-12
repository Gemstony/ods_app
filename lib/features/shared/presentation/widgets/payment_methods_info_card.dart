import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ods_app/l10n/messages.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/payment_method.dart';
import '../../../../widgets/widgets.dart';

/// Read-only payment-method catalogue for payers (e.g. Distributors).
///
/// Companion to [PaymentMethodsCard] — where that card manages methods,
/// this one only *presents* the active ones so a payer knows how they can
/// settle a delivery: the online option (ClickPesa) and every active
/// custom/offline method, with its destination details (Lipa Namba, bank
/// account, registered name) rendered as a "pay to" block that can be
/// copied to the clipboard.
class PaymentMethodsInfoCard extends ConsumerWidget {
  const PaymentMethodsInfoCard({
    super.key,
    required this.methodsProvider,
  });

  /// Feeds the active method list — e.g. `distributorPaymentMethodsProvider`.
  final FutureProvider<List<PaymentMethod>> methodsProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final methodsAsync = ref.watch(methodsProvider);
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l10n.paymentMethods,
                  style: text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            context.l10n.waysToPayForDeliveries,
            style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
          ),
          const SizedBox(height: AppSpacing.md),
          methodsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => ErrorView(
              message: context.l10n.couldNotLoadPaymentMethods,
              onRetry: () => ref.invalidate(methodsProvider),
            ),
            data: (methods) => methods.isEmpty
                ? Text(
                    context.l10n.noPaymentMethodsAvailable,
                    style: text.bodySmall?.copyWith(
                      color: AppColors.onSurfaceMuted,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < methods.length; i++) ...[
                        _MethodInfoTile(method: methods[i]),
                        if (i < methods.length - 1)
                          const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

/// One supported payment method — name, description and (when recorded)
/// the destination the payer sends money to.
class _MethodInfoTile extends StatelessWidget {
  final PaymentMethod method;

  const _MethodInfoTile({required this.method});

  bool get _hasDestination =>
      method.paymentNumber?.isNotEmpty == true ||
      method.paymentName?.isNotEmpty == true;

  Future<void> _copyDestination(BuildContext context) async {
    final value = method.paymentNumber?.isNotEmpty == true
        ? method.paymentNumber!
        : method.paymentName!;
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(context.l10n.copied(value))));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: Icon(
                  method.isSystem
                      ? Icons.smartphone_rounded
                      : Icons.payments_outlined,
                  color: AppColors.primary,
                  size: 16,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  method.name,
                  style: text.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (method.isSystem)
                StatusChip(
                  label: context.l10n.online,
                  type: StatusType.info,
                  isCompact: true,
                ),
            ],
          ),
          if (method.description != null && method.description!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Text(
                method.description!,
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
              ),
            ),
          if (_hasDestination)
            Container(
              margin: const EdgeInsets.only(top: AppSpacing.sm),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.payTo.toUpperCase(),
                          style: text.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                        if (method.paymentNumber?.isNotEmpty == true)
                          Text(
                            method.paymentNumber!,
                            style: text.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        if (method.paymentName?.isNotEmpty == true)
                          Text(
                            method.paymentName!,
                            style: text.bodySmall?.copyWith(
                              color: AppColors.onSurface,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _copyDestination(context),
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    color: AppColors.primary,
                    tooltip: context.l10n.copy,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
