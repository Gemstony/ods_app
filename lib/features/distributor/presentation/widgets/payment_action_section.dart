import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../widgets/widgets.dart';
import 'payment_flow_sheet.dart';

/// Section shown at the bottom of the delivery-detail screen when the
/// delivery is `pending_payment`. Opens the payment flow modal and calls
/// [onRefresh] when payment succeeds so the detail screen (and the caller
/// list) re-fetches.
class PaymentActionSection extends StatefulWidget {
  final Delivery delivery;
  final Future<void> Function() onRefresh;
  final Future<Delivery?> Function() onCheckStatus;
  final VoidCallback? onManualPaymentPending;
  final bool manualPaymentPending;

  const PaymentActionSection({
    super.key,
    required this.delivery,
    required this.onRefresh,
    required this.onCheckStatus,
    this.onManualPaymentPending,
    this.manualPaymentPending = false,
  });

  @override
  State<PaymentActionSection> createState() => _PaymentActionSectionState();
}

class _PaymentActionSectionState extends State<PaymentActionSection> {
  bool _checkingStatus = false;

  Future<void> _checkPaymentStatus() async {
    if (_checkingStatus) return;

    final messenger = ScaffoldMessenger.of(context);
    setState(() => _checkingStatus = true);
    String message;
    try {
      final latestDelivery = await widget.onCheckStatus();
      if (latestDelivery == null) {
        message = 'Unable to check payment status. Please try again.';
      } else if (latestDelivery.status != DeliveryStatus.pending_payment) {
        message = latestDelivery.status == DeliveryStatus.paid
            ? 'Payment approved. Your delivery is ready for processing.'
            : 'Payment status updated: '
                '${latestDelivery.status.displayLabel}.';
      } else if (latestDelivery.manualPaymentPending) {
        message = 'Payment is still awaiting manager approval.';
      } else {
        message =
            'No manual payment is awaiting approval. You may retry payment.';
      }
    } catch (_) {
      message = 'Unable to check payment status. Please try again.';
    } finally {
      if (mounted) setState(() => _checkingStatus = false);
    }

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final delivery = widget.delivery;
    if (delivery.status != DeliveryStatus.pending_payment) {
      return const SizedBox.shrink();
    }

    final isManualPaymentPending =
        widget.manualPaymentPending || delivery.manualPaymentPending;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.payment_rounded,
                  size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(
                isManualPaymentPending
                    ? 'Manual payment pending'
                    : 'Payment required',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            isManualPaymentPending
                ? 'Your manual payment request is waiting for approval. Check '
                    'its status instead of submitting another payment.'
                : 'Complete payment to unlock this delivery for processing.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: isManualPaymentPending
                ? _checkingStatus
                    ? 'Checking status…'
                    : 'Check payment status'
                : 'Pay ${delivery.totalAmountLabel}',
            icon: isManualPaymentPending
                ? Icons.refresh_rounded
                : Icons.payment_rounded,
            variant: isManualPaymentPending
                ? AppButtonVariant.secondary
                : AppButtonVariant.primary,
            isLoading: _checkingStatus,
            onPressed: isManualPaymentPending
                ? _checkingStatus
                    ? null
                    : _checkPaymentStatus
                : () async {
                    final success = await PaymentFlowSheet.show(
                      context,
                      delivery,
                      onManualPaymentPending: widget.onManualPaymentPending,
                    );
                    if (success == true) await widget.onRefresh();
                  },
          ),
          if (_checkingStatus) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Checking payment status...',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
