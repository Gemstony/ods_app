import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../manager/presentation/providers/manual_payments_provider.dart';
import '../../../manager/presentation/screens/manual_payments_screen.dart';
import '../providers/owner_ledger_providers.dart';
import '../screens/owner_earnings_screen.dart';
import '../screens/owner_payments_screen.dart';
import '../screens/owner_payouts_screen.dart';
import '../screens/owner_reconciliation_screen.dart';

class OwnerLedgerSection extends ConsumerWidget {
  const OwnerLedgerSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          icon: Icons.menu_book_rounded,
          title: context.l10n.ledger,
        ),
        const SizedBox(height: AppSpacing.xs),
        _LedgerTapCard(
          icon: Icons.payments_rounded,
          color: AppColors.primary,
          title: context.l10n.payments,
          subtitle: context.l10n.allPaymentAttempts,
          provider: ownerPaymentsProvider,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const OwnerPaymentsScreen(),
          )),
        ),
        const SizedBox(height: AppSpacing.sm),
        _LedgerTapCard(
          icon: Icons.attach_money_rounded,
          color: AppColors.accent,
          title: context.l10n.earnings,
          subtitle: context.l10n.riderDispatcherCompensation,
          provider: ownerEarningsProvider,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const OwnerEarningsScreen(),
          )),
        ),
        const SizedBox(height: AppSpacing.sm),
        _LedgerTapCard(
          icon: Icons.account_balance_wallet_rounded,
          color: AppColors.info,
          title: context.l10n.payoutBatches,
          subtitle: context.l10n.paymentsOutToRiders,
          provider: ownerPayoutsProvider,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const OwnerPayoutsScreen(),
          )),
        ),
        const SizedBox(height: AppSpacing.sm),
        // Phase 13.7 — Manual payment approvals (Owner fallback)
        _LedgerTapCard(
          icon: Icons.pending_actions_rounded,
          color: AppColors.warning,
          title: context.l10n.manualApprovals,
          subtitle: context.l10n.cashOffAppPayments,
          provider: ownerPendingManualPaymentsProvider,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const ManualPaymentsScreen(forOwner: true),
          )),
        ),
        const SizedBox(height: AppSpacing.lg),
        _SectionHeader(
          icon: Icons.sync_rounded,
          title: context.l10n.paymentReconciliation,
        ),
        const SizedBox(height: AppSpacing.xs),
        _ReconciliationTile(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const OwnerReconciliationScreen(),
          )),
        ),
      ],
    );
  }
}

// ─── Unchanged from 11.6 ────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: AppSpacing.xs),
        Text(
          title,
          style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _LedgerTapCard<T> extends ConsumerWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final FutureProvider<List<T>> provider;
  final VoidCallback onTap;

  const _LedgerTapCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.provider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(provider);
    final text = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  async.when(
                    loading: () => Text(
                      context.l10n.loading,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                    error: (_, __) => Text(
                      subtitle,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                    data: (items) => Text(
                      context.l10n.ledgerEntryCount(items.length),
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.onSurfaceMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReconciliationTile extends ConsumerWidget {
  final VoidCallback onTap;
  const _ReconciliationTile({required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(reconciliationLastRunProvider);
    final text = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.sync_rounded,
                color: AppColors.warning,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.runReconciliation,
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  async.when(
                    loading: () => Text(
                      context.l10n.loading,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                    error: (_, __) => Text(
                      context.l10n.reconcileLocalVsClickpesa,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                    data: (last) {
                      if (!last.hasRun) {
                        return Text(
                          context.l10n.neverRun,
                          style: text.bodySmall?.copyWith(
                            color: AppColors.warning,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }
                      final ranAt = last.ranAt;
                      return Text(
                        context.l10n.lastRunTime(ranAt == null ? '' : _relative(ranAt)),
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.onSurfaceMuted,
            ),
          ],
        ),
      ),
    );
  }

  static String _relative(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return messages.justNow;
    if (diff.inMinutes < 60) return messages.mAgo(diff.inMinutes);
    if (diff.inHours < 24) return messages.hAgo(diff.inHours);
    if (diff.inDays < 7) return messages.dAgo(diff.inDays);
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}
