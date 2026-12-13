import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/payment.dart' as payment_model;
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
        message = messages.unableToCheckPaymentStatusPleaseTryAgain;
      } else if (latestDelivery.status != DeliveryStatus.pending_payment) {
        message = latestDelivery.status == DeliveryStatus.paid
            ? messages.paymentApprovedYourDeliveryIsReadyForProcessing
            : messages.paymentStatusUpdated(latestDelivery.status.displayLabel);
      } else if (latestDelivery.manualPaymentPending) {
        message = messages.paymentIsStillAwaitingManagerApproval;
      } else if (latestDelivery.payments?.any((payment) =>
              payment.method == payment_model.PaymentMethod.clickpesa &&
              payment.status.isInFlight) ==
          true) {
        message =
            'ClickPesa is still pending. Check your phone and enter your PIN.';
      } else {
        message = messages.noManualPaymentIsAwaitingApprovalYouMayRetry;
      }
    } catch (_) {
      message = messages.unableToCheckPaymentStatusPleaseTryAgain;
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
    final isClickPesaPending = delivery.payments?.any((payment) =>
            payment.method == payment_model.PaymentMethod.clickpesa &&
            payment.status.isInFlight) ==
        true;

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
                    ? context.l10n.manualPaymentPending
                    : isClickPesaPending
                        ? context.l10n.waitingForConfirmation
                        : context.l10n.paymentRequired,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            isManualPaymentPending
                ? context.l10n.yourManualPaymentRequestIsWaitingForApprovalCheck
                : isClickPesaPending
                    ? context.l10n.enterYourPinOnTheUssdPromptToConfirm
                    : context
                        .l10n.completePaymentToUnlockThisDeliveryForProcessing,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: isManualPaymentPending || isClickPesaPending
                ? _checkingStatus
                    ? context.l10n.checkingStatus
                    : context.l10n.checkPaymentStatus
                : context.l10n.pay(
                    '${delivery.currency} ${delivery.remainingBalance.toStringAsFixed(0)}'),
            icon: isManualPaymentPending || isClickPesaPending
                ? Icons.refresh_rounded
                : Icons.payment_rounded,
            variant: isManualPaymentPending || isClickPesaPending
                ? AppButtonVariant.secondary
                : AppButtonVariant.primary,
            isLoading: _checkingStatus,
            onPressed: isManualPaymentPending || isClickPesaPending
                ? _checkingStatus
                    ? null
                    : _checkPaymentStatus
                : () async {
                    await PaymentFlowSheet.show(
                      context,
                      delivery,
                      onManualPaymentPending: widget.onManualPaymentPending,
                    );
                    // The push can finish after this sheet closes; keep its
                    // pending row visible and let the detail screen poll.
                    await widget.onRefresh();
                  },
          ),
          if (_checkingStatus) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.l10n.checkingPaymentStatus,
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
