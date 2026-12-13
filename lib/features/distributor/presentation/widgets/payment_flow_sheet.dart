import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/tanzania_phone_input_formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/payment.dart';
import '../../../../data/models/payment_method.dart' as pm;
import '../../../../shared/providers/auth_provider.dart';
import '../../../../widgets/widgets.dart';
import '../providers/payment_flow_providers.dart';

/// Modal bottom sheet driving one payment attempt.
///
/// Returns `true` when the payment completes successfully (parent
/// should refresh). Returns `null` on manual dismissal OR when a manual
/// payment was recorded — delivery stays `pending_payment` until the
/// Manager approves.
class PaymentFlowSheet extends ConsumerStatefulWidget {
  final Delivery delivery;
  final VoidCallback? onManualPaymentPending;

  const PaymentFlowSheet({
    super.key,
    required this.delivery,
    this.onManualPaymentPending,
  });

  static Future<bool?> show(
    BuildContext context,
    Delivery delivery, {
    VoidCallback? onManualPaymentPending,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PaymentFlowSheet(
        delivery: delivery,
        onManualPaymentPending: onManualPaymentPending,
      ),
    );
  }

  @override
  ConsumerState<PaymentFlowSheet> createState() => _PaymentFlowSheetState();
}

class _PaymentFlowSheetState extends ConsumerState<PaymentFlowSheet> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  final _payerNameController = TextEditingController();
  final _referenceController = TextEditingController();
  pm.PaymentMethod? _selectedMethod;
  bool _preFilled = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(currentUserProvider);
    if (user?.phone != null && user!.phone.isNotEmpty) {
      _phoneController.text = _normalizePhone(user.phone);
    }
    final total = widget.delivery.remainingBalance > 0
        ? widget.delivery.remainingBalance
        : widget.delivery.totalAmount;
    if (total != null) {
      _amountController.text = total.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    _payerNameController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  static String _normalizePhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('255') && digits.length == 12) return digits;
    if (digits.startsWith('0') && digits.length == 10) {
      return '255${digits.substring(1)}';
    }
    return digits;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(paymentFlowProvider(widget.delivery.id));

    ref.listen<PaymentFlowState>(
      paymentFlowProvider(widget.delivery.id),
      (prev, next) {
        if (prev is! PaymentFlowAwaitingApproval &&
            next is PaymentFlowAwaitingApproval) {
          widget.onManualPaymentPending?.call();
        }
        if (next is PaymentFlowSuccess && _preFilled == false) {
          _preFilled = true;
          final navigator = Navigator.of(context);
          Future.delayed(const Duration(milliseconds: 900), () {
            if (mounted && navigator.canPop()) navigator.pop(true);
          });
        }
      },
    );

    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Material(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: SingleChildScrollView(
            child: Padding(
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
                    context.l10n.payForDelivery,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.delivery.trackingId,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceMuted,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildBody(state),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(PaymentFlowState state) {
    return switch (state) {
      PaymentFlowIdle() => _buildIdle(),
      PaymentFlowBusy(:final message) => _buildBusy(message),
      PaymentFlowInFlight(:final payment) => _buildInFlight(payment),
      PaymentFlowAwaitingApproval(:final payment) =>
        _buildAwaitingApproval(payment),
      PaymentFlowSuccess(:final payment) => _buildSuccess(payment),
      PaymentFlowFailed(:final payment) => _buildFailed(payment),
      PaymentFlowError(:final message) => _buildError(message),
    };
  }

  // ─── Idle ────────────────────────────────────────────────
  Widget _buildIdle() {
    final methodsAsync = ref.watch(distributorPaymentMethodsProvider);
    final amountLabel =
        '${widget.delivery.currency} ${widget.delivery.remainingBalance.toStringAsFixed(0)}';
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Row(
            children: [
              const Icon(Icons.receipt_long_rounded,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l10n.totalDue,
                  style: text.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              ),
              Text(
                amountLabel,
                style: text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        methodsAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.couldNotLoadPaymentMethods,
                textAlign: TextAlign.center,
                style: text.bodySmall?.copyWith(color: AppColors.error),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: context.l10n.retry,
                onPressed: () =>
                    ref.invalidate(distributorPaymentMethodsProvider),
                variant: AppButtonVariant.secondary,
              ),
            ],
          ),
          data: _buildPaymentOptions,
        ),
        const SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
      ],
    );
  }

  /// Payment options split by method kind: the system ClickPesa USSD
  /// push (only when active) and every active custom/offline method.
  Widget _buildPaymentOptions(List<pm.PaymentMethod> methods) {
    final text = Theme.of(context).textTheme;

    final clickPesaActive = methods.any((m) => m.isSystem && m.isActive);
    final customMethods =
        methods.where((m) => !m.isSystem && m.isActive).toList();

    if (!clickPesaActive && customMethods.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Text(
          context.l10n.noPaymentMethodsAvailable,
          textAlign: TextAlign.center,
          style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
        ),
      );
    }

    // A previously picked method may have been deactivated meanwhile —
    // treat it as unselected rather than rebuilding around a stale id.
    final selected = customMethods.any((m) => m.id == _selectedMethod?.id)
        ? _selectedMethod
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Section 1: ClickPesa USSD push (system method) ──
        if (clickPesaActive) ...[
          Text(
            context.l10n.ussdPromptWillBeSentTo,
            style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
          ),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: tanzaniaPhoneInputFormatters,
            decoration: InputDecoration(
              hintText: context.l10n.label0712345678Or255712345678,
              prefixIcon: const Icon(Icons.phone_rounded),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: context.l10n.amount,
              prefixIcon: const Icon(Icons.payments_outlined),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: context.l10n.sendUssdPrompt,
            icon: Icons.sms_rounded,
            onPressed: _onSubmit,
          ),
        ],
        if (clickPesaActive && customMethods.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Center(
            child: Text(
              context.l10n.or,
              style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        // ── Section 2: branch / offline methods ──
        if (customMethods.isNotEmpty)
          _buildManualSection(customMethods, selected),
      ],
    );
  }

  /// "Pay at branch" — the payer picks the custom method they used and
  /// records proof of payment (amount, payer name, optional reference).
  Widget _buildManualSection(
    List<pm.PaymentMethod> methods,
    pm.PaymentMethod? selected,
  ) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(Icons.storefront_rounded,
                size: 18, color: AppColors.primary),
            const SizedBox(width: AppSpacing.xs),
            Text(
              context.l10n.payAtBranchTitle,
              style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          context.l10n.selectPaymentMethod,
          style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final method in methods)
              ChoiceChip(
                label: Text(method.name),
                selected: selected?.id == method.id,
                onSelected: (_) => setState(() => _selectedMethod = method),
              ),
          ],
        ),
        if (selected != null) ...[
          if (selected.paymentNumber?.isNotEmpty == true ||
              selected.paymentName?.isNotEmpty == true) ...[
            const SizedBox(height: AppSpacing.md),
            _PayToBlock(method: selected),
          ],
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: context.l10n.amountPaid,
              prefixIcon: const Icon(Icons.payments_outlined),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _payerNameController,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: context.l10n.payerName,
              hintText: context.l10n.payerNameHint,
              prefixIcon: const Icon(Icons.badge_outlined),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _referenceController,
            decoration: InputDecoration(
              labelText: context.l10n.phoneOrPaymentReferenceOptional,
              hintText: context.l10n.eGTransactionIdOrSenderPhone,
              prefixIcon: const Icon(Icons.tag_rounded),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: context.l10n.recordPayment,
            icon: Icons.check_circle_outline_rounded,
            onPressed: () => _onManualRecord(selected),
          ),
        ],
      ],
    );
  }

  void _onSubmit() {
    final rawPhone = _phoneController.text.trim();
    final phoneError = Validators.phone(rawPhone);
    if (phoneError != null) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: Text(phoneError),
        ));
      return;
    }
    final amount = double.tryParse(
      _amountController.text.trim().replaceAll(',', ''),
    );
    final due = widget.delivery.remainingBalance > 0
        ? widget.delivery.remainingBalance
        : widget.delivery.totalAmount ?? 0;
    if (amount == null || amount <= 0 || amount > due) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(context.l10n.enterAValidNumber)));
      return;
    }
    final phone = _normalizePhone(rawPhone);
    ref
        .read(paymentFlowProvider(widget.delivery.id).notifier)
        .initiate(phoneNumber: phone, amount: amount);
  }

  void _onManualRecord(pm.PaymentMethod method) {
    final messenger = ScaffoldMessenger.of(context);
    final amount = double.tryParse(
      _amountController.text.trim().replaceAll(',', ''),
    );
    if (amount == null || amount <= 0) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.enterAValidNumber)),
        );
      return;
    }

    final payerName = _payerNameController.text.trim();
    if (payerName.isEmpty) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(messages.isRequired(messages.payerName)),
          ),
        );
      return;
    }

    final reference = _referenceController.text.trim();
    ref.read(paymentFlowProvider(widget.delivery.id).notifier).initiateManual(
          paymentMethodId: method.id,
          amount: amount,
          payerName: payerName,
          paymentReference: reference.isEmpty ? null : reference,
        );
  }

  Future<void> _onCheckStatusTap() async {
    await ref
        .read(paymentFlowProvider(widget.delivery.id).notifier)
        .refreshNow();

    if (!mounted) return;

    // If the state transitioned to Success / Failed / Error, the sheet
    // will already reflect that change (listener pops on success,
    // _buildFailed / _buildError render inline). Only show the
    // "still waiting" snackbar when the state hasn't moved.
    final state = ref.read(paymentFlowProvider(widget.delivery.id));
    if (state is PaymentFlowAwaitingApproval) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: Text(messages.stillAwaitingManagerApproval),
        ));
    }
  }

  // ─── Busy ────────────────────────────────────────────────
  Widget _buildBusy(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Column(
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: AppSpacing.md),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // ─── In-flight (ClickPesa) ───────────────────────────────
  Widget _buildInFlight(Payment payment) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.infoSurface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(color: AppColors.info.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              const Icon(Icons.sms_rounded, size: 40, color: AppColors.info),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.l10n.checkYourPhone,
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                payment.ussd?.message ??
                    context.l10n.enterYourPinOnTheUssdPromptToConfirm,
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                context.l10n.waitingForConfirmation,
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: context.l10n.refreshStatus,
          icon: Icons.refresh_rounded,
          onPressed: () => ref
              .read(paymentFlowProvider(widget.delivery.id).notifier)
              .refreshNow(),
          variant: AppButtonVariant.secondary,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          context.l10n.reference(payment.reference),
          textAlign: TextAlign.center,
          style: text.bodySmall?.copyWith(
            color: AppColors.onSurfaceSubtle,
            fontFamily: 'monospace',
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.closePaymentWillStillComplete),
        ),
      ],
    );
  }

  // ─── Awaiting approval (manual) ──────────────────────────
  Widget _buildAwaitingApproval(Payment payment) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.warningSurface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              const Icon(Icons.hourglass_top_rounded,
                  size: 48, color: AppColors.warning),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.l10n.awaitingApproval,
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                context.l10n.manualPaymentRecorded(
                    payment.methodLabel.toLowerCase(), payment.amountLabel),
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.reference(payment.reference),
          textAlign: TextAlign.center,
          style: text.bodySmall?.copyWith(
            color: AppColors.onSurfaceSubtle,
            fontFamily: 'monospace',
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: context.l10n.checkStatus,
          icon: Icons.refresh_rounded,
          onPressed: _onCheckStatusTap,
          variant: AppButtonVariant.secondary,
        ),
        const SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.close),
        ),
      ],
    );
  }

  // ─── Success ─────────────────────────────────────────────
  Widget _buildSuccess(Payment payment) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        const Icon(Icons.check_circle_rounded,
            size: 64, color: AppColors.success),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.paymentReceived,
          style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          payment.amountLabel,
          style: text.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.success,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // ─── Failed ──────────────────────────────────────────────
  Widget _buildFailed(Payment payment) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.cancel_rounded, size: 48, color: AppColors.error),
        const SizedBox(height: AppSpacing.sm),
        Text(
          context.l10n.paymentFailed,
          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        if (payment.failureReason != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            payment.failureReason!,
            style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: context.l10n.tryAgain,
          icon: Icons.refresh_rounded,
          onPressed: () => ref
              .read(paymentFlowProvider(widget.delivery.id).notifier)
              .reset(),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.close),
        ),
      ],
    );
  }

  // ─── Error ───────────────────────────────────────────────
  Widget _buildError(String message) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.error_outline_rounded,
            size: 48, color: AppColors.warning),
        const SizedBox(height: AppSpacing.sm),
        Text(
          message,
          style: text.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: context.l10n.refreshStatus,
          icon: Icons.refresh_rounded,
          onPressed: () => ref
              .read(paymentFlowProvider(widget.delivery.id).notifier)
              .refreshNow(),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.close),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// "Pay to" block — destination details of the selected custom method
// ═══════════════════════════════════════════════════════════════

class _PayToBlock extends StatelessWidget {
  final pm.PaymentMethod method;
  const _PayToBlock({required this.method});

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
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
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
    );
  }
}
