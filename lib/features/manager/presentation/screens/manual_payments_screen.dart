import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/manager_manual_payment.dart';
import '../../../../data/repositories/manual_payment_repository.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/screens/delivery_detail_screen.dart';
import '../providers/manager_delivery_providers.dart';
import '../providers/manual_payments_provider.dart';

/// Shared approval screen used by Manager (branch-scoped) and Owner
/// (all-branches fallback).
///
/// Constructor flag `forOwner` determines which provider is watched and
/// which repository method branch is used. All UI + behaviour identical.
class ManualPaymentsScreen extends ConsumerWidget {
  final bool forOwner;
  const ManualPaymentsScreen({super.key, this.forOwner = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = forOwner
        ? ownerPendingManualPaymentsProvider
        : managerPendingManualPaymentsProvider;
    final async = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(
        title: Text(forOwner
            ? context.l10n.manualPaymentApprovals
            : context.l10n.approvals),
      ),
      body: async.when(
        loading: () =>
            LoadingView(message: context.l10n.loadingPendingPayments),
        error: (_, __) => ErrorView(
          message: context.l10n.couldNotLoadPendingPayments,
          onRetry: () => ref.invalidate(provider),
        ),
        data: (payments) {
          if (payments.isEmpty) {
            return EmptyView(
              title: context.l10n.noPendingApprovals,
              subtitle:
                  context.l10n.manualPaymentsWaitingForApprovalWillAppearHere,
              icon: Icons.check_circle_outline_rounded,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(provider);
              await ref.read(provider.future);
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.screenH),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: payments.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (_, i) => _PendingPaymentCard(
                payment: payments[i],
                forOwner: forOwner,
                onSuccess: () => ref.invalidate(provider),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Pending payment card
// ═══════════════════════════════════════════════════════════════

class _PendingPaymentCard extends ConsumerStatefulWidget {
  final ManagerManualPayment payment;
  final bool forOwner;
  final VoidCallback onSuccess;
  const _PendingPaymentCard({
    required this.payment,
    required this.forOwner,
    required this.onSuccess,
  });

  @override
  ConsumerState<_PendingPaymentCard> createState() =>
      _PendingPaymentCardState();
}

class _PendingPaymentCardState extends ConsumerState<_PendingPaymentCard> {
  bool _busy = false;
  bool _openingDetails = false;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final p = widget.payment;

    final canOpenDetails = !widget.forOwner && p.delivery != null;
    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      side: BorderSide(color: AppColors.border),
    );

    return Material(
      color: AppColors.card,
      shape: cardShape,
      child: InkWell(
        onTap: canOpenDetails && !_busy && !_openingDetails
            ? _openDeliveryDetails
            : null,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.receipt_long_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      p.reference,
                      style: text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'monospace',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    p.amountLabel,
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxs),
              Row(
                children: [
                  _Chip(label: p.methodLabel, color: AppColors.info),
                  const SizedBox(width: 6),
                  _Chip(label: p.stageLabel, color: AppColors.onSurfaceMuted),
                ],
              ),
              if (p.delivery != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '${context.l10n.orderTotal}: ${p.currency} ${p.delivery!.totalAmount.toStringAsFixed(0)}'
                  '  |  ${context.l10n.alreadyPaid}: ${p.currency} ${p.delivery!.amountPaid.toStringAsFixed(0)}'
                  '  |  ${context.l10n.remainingDue}: ${p.currency} ${p.delivery!.remainingBalance.toStringAsFixed(0)}',
                  style: text.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Icon(
                      Icons.local_shipping_outlined,
                      size: 14,
                      color: AppColors.onSurfaceMuted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        p.delivery!.trackingId,
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (canOpenDetails)
                      _openingDetails
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: AppColors.onSurfaceMuted,
                            ),
                  ],
                ),
              ],
              if (p.initiatedBy != null) ...[
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline_rounded,
                      size: 14,
                      color: AppColors.onSurfaceMuted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        p.initiatedBy!.name,
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              if (p.payerName != null && p.payerName!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      Icons.badge_outlined,
                      size: 14,
                      color: AppColors.onSurfaceMuted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${context.l10n.payer}: ${p.payerName}',
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              if (p.paymentReference != null &&
                  p.paymentReference!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      Icons.confirmation_number_outlined,
                      size: 14,
                      color: AppColors.onSurfaceMuted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        p.paymentReference!,
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                          fontFamily: 'monospace',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _busy || _openingDetails ? null : _onRejectTap,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: BorderSide(
                          color: AppColors.error.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(context.l10n.reject),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: ElevatedButton(
                      onPressed:
                          _busy || _openingDetails ? null : _onApproveTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: _busy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(p.delivery != null &&
                                  p.amount < p.delivery!.remainingBalance
                              ? context.l10n.approvePartialPayment
                              : context.l10n.approve),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openDeliveryDetails() async {
    final deliveryId = widget.payment.delivery?.id;
    if (widget.forOwner || deliveryId == null || _openingDetails) return;

    setState(() => _openingDetails = true);
    ref.invalidate(managerDeliveryDetailProvider(deliveryId));

    try {
      final delivery = await ref.read(
        managerDeliveryDetailProvider(deliveryId).future,
      );
      if (!mounted) return;

      await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => DeliveryDetailScreen(
          delivery: delivery,
          showManagerVerification: true,
          onRefresh: () => _refreshDeliveryDetails(deliveryId),
        ),
      ));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(messages.couldNotLoadOrderDetails)),
        );
    } finally {
      if (mounted) setState(() => _openingDetails = false);
    }
  }

  Future<Delivery?> _refreshDeliveryDetails(int deliveryId) async {
    ref.invalidate(managerDeliveryDetailProvider(deliveryId));
    try {
      return await ref.read(managerDeliveryDetailProvider(deliveryId).future);
    } catch (_) {
      return null;
    }
  }

  Future<void> _onApproveTap() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(widget.payment.delivery != null &&
                widget.payment.amount <
                    widget.payment.delivery!.remainingBalance
            ? context.l10n.confirmPartialPayment
            : messages.approvePayment),
        content: Text(
          '${messages.confirmThatYouHaveReceivedInFor(widget.payment.amountLabel, widget.payment.methodLabel.toLowerCase(), widget.payment.delivery?.trackingId ?? messages.thisDelivery)}'
          '${widget.payment.delivery != null && widget.payment.amount < widget.payment.delivery!.remainingBalance ? "\n\n${context.l10n.partialApprovalNotice}" : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(messages.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(messages.approve),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await _runAction(
      action: (repo) => repo.approve(
        paymentId: widget.payment.id,
        forOwner: widget.forOwner,
      ),
      successMessage: messages.paymentApproved,
    );
  }

  Future<void> _onRejectTap() async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const _RejectReasonDialog(),
    );
    if (reason == null || !mounted) return;
    await _runAction(
      action: (repo) => repo.reject(
        paymentId: widget.payment.id,
        reason: reason,
        forOwner: widget.forOwner,
      ),
      successMessage: messages.paymentRejected,
    );
  }

  Future<void> _runAction({
    required Future<dynamic> Function(ManualPaymentRepository) action,
    required String successMessage,
  }) async {
    setState(() => _busy = true);

    final repo = ref.read(manualPaymentRepositoryProvider);
    final result = await action(repo);

    if (!mounted) return;
    setState(() => _busy = false);

    result.fold(
      onSuccess: (_) {
        widget.onSuccess();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(successMessage)));
      },
      onFailure: (f) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(f.message)));
      },
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Reject reason dialog
// ═══════════════════════════════════════════════════════════════

class _RejectReasonDialog extends StatefulWidget {
  const _RejectReasonDialog();

  @override
  State<_RejectReasonDialog> createState() => _RejectReasonDialogState();
}

class _RejectReasonDialogState extends State<_RejectReasonDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.rejectPayment),
      content: TextField(
        controller: _controller,
        maxLines: 3,
        decoration: InputDecoration(
          labelText: context.l10n.reason,
          hintText: context.l10n.eGCashNotReceivedAtBranch,
          errorText: _error,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final reason = _controller.text.trim();
            if (reason.length < 5) {
              setState(() => _error = context.l10n.atLeast5CharactersRequired);
              return;
            }
            Navigator.of(context).pop(reason);
          },
          child: Text(context.l10n.reject),
        ),
      ],
    );
  }
}
