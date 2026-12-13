import 'dart:async';

import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:ods_app/data/models/delivery_item.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/external_launcher.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/dispatcher_ticket.dart';
import '../../../../data/models/payment.dart' as payment_model;
import '../../../../data/models/verification_issue_result.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../../../distributor/presentation/providers/payment_flow_providers.dart';
import '../../../distributor/presentation/widgets/payment_action_section.dart';
import '../../../distributor/presentation/widgets/verification_codes_sheet.dart';

/// Shared delivery-detail screen.
///
/// Optional role-specific sections render at the bottom when the
/// corresponding flag is set:
///   - `showDistributorPayment`      → payment CTA for `pending_payment`
///   - `showDistributorVerification` → saved codes or an eligible issue CTA
///   - `showManagerVerification`     → read-only pickup code for managers
///
/// Everything else (contacts, route, records, timeline, pricing, items,
/// dispatch ticket, notes, and extra sections) is common to all roles.
class DeliveryDetailScreen extends ConsumerStatefulWidget {
  final Delivery delivery;
  final Future<Delivery?> Function()? onRefresh;
  final List<Widget> extraSections;
  final bool showDistributorPayment;
  final bool showDistributorVerification;
  final bool showManagerVerification;

  const DeliveryDetailScreen({
    super.key,
    required this.delivery,
    this.onRefresh,
    this.extraSections = const [],
    this.showDistributorPayment = false,
    this.showDistributorVerification = false,
    this.showManagerVerification = false,
  });

  @override
  ConsumerState<DeliveryDetailScreen> createState() =>
      _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends ConsumerState<DeliveryDetailScreen> {
  late Delivery _delivery;
  bool _manualPaymentPending = false;
  bool _loadingPaymentHistory = false;
  Timer? _clickPesaPoll;
  bool _checkingClickPesa = false;
  int _pollAttempts = 0;

  @override
  void initState() {
    super.initState();
    _delivery = widget.delivery;
    _loadingPaymentHistory =
        widget.delivery.payments == null && widget.onRefresh != null;
    // List and dashboard responses omit payment history; fetch the detail
    // record on entry rather than waiting for the first pull-to-refresh.
    if (_loadingPaymentHistory) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _refreshLatestDelivery();
      });
    }
    if (widget.delivery.payments != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _updateClickPesaPolling();
      });
    }
  }

  @override
  void didUpdateWidget(covariant DeliveryDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.delivery.id != widget.delivery.id) {
      _clickPesaPoll?.cancel();
      _pollAttempts = 0;
      _delivery = widget.delivery;
      _updateClickPesaPolling();
    }
  }

  @override
  void dispose() {
    _clickPesaPoll?.cancel();
    super.dispose();
  }

  payment_model.Payment? get _latestClickPesa {
    final payments = _delivery.payments;
    if (payments == null) return null;
    for (final payment in payments.reversed) {
      if (payment.method == payment_model.PaymentMethod.clickpesa) {
        return payment;
      }
    }
    return null;
  }

  void _updateClickPesaPolling() {
    final payment = _latestClickPesa;
    if (payment == null || !payment.status.isInFlight) {
      _clickPesaPoll?.cancel();
      _clickPesaPoll = null;
      _pollAttempts = 0;
    } else if (_clickPesaPoll == null && _pollAttempts < 120) {
      _clickPesaPoll = Timer.periodic(const Duration(seconds: 5), (_) {
        _checkClickPesa();
      });
    }
  }

  Future<void> _checkClickPesa() async {
    final payment = _latestClickPesa;
    if (_checkingClickPesa || payment == null || !payment.status.isInFlight) {
      return;
    }
    _checkingClickPesa = true;
    try {
      final result =
          await ref.read(paymentRepositoryProvider).refresh(payment.id);
      if (!mounted) return;
      if (result.isSuccess) await _refreshLatestDelivery();
    } finally {
      _checkingClickPesa = false;
      _pollAttempts++;
      if (_pollAttempts >= 120) {
        _clickPesaPoll?.cancel();
        _clickPesaPoll = null;
      }
    }
  }

  Future<Delivery?> _refreshLatestDelivery() async {
    if (widget.onRefresh == null) return null;
    try {
      final updated = await widget.onRefresh!();
      if (!mounted) return updated;
      setState(() {
        _loadingPaymentHistory = false;
        if (updated != null) {
          _delivery = updated;
          _manualPaymentPending = updated.manualPaymentPending;
        }
      });
      _updateClickPesaPolling();
      return updated;
    } catch (_) {
      if (mounted) setState(() => _loadingPaymentHistory = false);
      return null;
    }
  }

  Future<void> _refresh() async {
    await _refreshLatestDelivery();
  }

  bool _canIssueVerification(Delivery d) {
    return const {
      DeliveryStatus.paid,
      DeliveryStatus.batched,
      DeliveryStatus.assigned,
      DeliveryStatus.accepted,
      DeliveryStatus.picked_up,
      DeliveryStatus.dispatched,
    }.contains(d.status);
  }

  bool _hasPricingDetails(Delivery d) =>
      d.distanceKm != null ||
      d.ratePerKm != null ||
      d.minimumFee != null ||
      d.roundingIncrement != null ||
      d.calculatedFee != null;

  bool _hasOperationalDetails(Delivery d) =>
      d.riderId != null ||
      d.riderName != null ||
      d.assignedAt != null ||
      d.assignmentExpiresAt != null ||
      d.acceptedAt != null ||
      d.pickedUpAt != null ||
      d.deliveredAt != null ||
      d.dispatcherId != null ||
      d.dispatchedAt != null ||
      d.batchId != null ||
      d.batchWindowStart != null ||
      d.batchWindowEnd != null ||
      d.assignmentGroupId != null ||
      d.hoursAtBranch != null ||
      d.cancelledAt != null ||
      d.cancelledBy != null ||
      d.cancellationReason != null;

  @override
  Widget build(BuildContext context) {
    final d = _delivery;

    // Prefetch the active payment-method catalogue so the payment sheet
    // opens with the right sections (ClickPesa vs branch methods) resolved.
    if (widget.showDistributorPayment &&
        d.status == DeliveryStatus.pending_payment) {
      ref.watch(distributorPaymentMethodsProvider);
    }

    return Scaffold(
      appBar: AppBar(title: Text(d.trackingId)),
      body: RefreshIndicator(
        onRefresh: widget.onRefresh == null ? () async {} : _refresh,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenH),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            _HeaderCard(
              delivery: d,
              manualPaymentPending:
                  _manualPaymentPending || d.manualPaymentPending,
            ),
            if (widget.showDistributorPayment &&
                _latestClickPesa != null &&
                (_latestClickPesa!.status.isInFlight ||
                    _latestClickPesa!.status ==
                        payment_model.PaymentStatus.failed ||
                    _latestClickPesa!.status ==
                        payment_model.PaymentStatus.cancelled ||
                    _latestClickPesa!.status ==
                        payment_model.PaymentStatus.expired) &&
                d.status == DeliveryStatus.pending_payment) ...[
              const SizedBox(height: AppSpacing.sm),
              _SurfaceCard(children: [
                Text(
                  _latestClickPesa!.status.isInFlight
                      ? 'ClickPesa pending: check your phone and enter your PIN.'
                      : 'ClickPesa ${_latestClickPesa!.status.displayLabel}: '
                          '${_latestClickPesa!.failureReason ?? "Please try again."}',
                  style: TextStyle(
                    color: _latestClickPesa!.status.isInFlight
                        ? AppColors.warning
                        : AppColors.error,
                  ),
                ),
                if (_latestClickPesa!.status.isInFlight)
                  TextButton.icon(
                    onPressed: _checkingClickPesa ? null : _checkClickPesa,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.l10n.refreshStatus),
                  ),
              ]),
            ],
            if (d.status == DeliveryStatus.pending_payment &&
                (d.paymentStatus == 'partial' ||
                    d.paymentStatus == 'rejected')) ...[
              const SizedBox(height: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: d.paymentStatus == 'rejected'
                      ? AppColors.error.withValues(alpha: 0.1)
                      : AppColors.warningSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.paymentStatus == 'rejected'
                          ? context.l10n.paymentRejectedBadge
                          : context.l10n.partialPayment,
                      style: TextStyle(
                        color: d.paymentStatus == 'rejected'
                            ? AppColors.error
                            : AppColors.warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (d.paymentStatus == 'rejected' &&
                        d.rejectionReason != null)
                      Text('${context.l10n.reason}: ${d.rejectionReason}'),
                    Text(
                      '${context.l10n.alreadyPaid}: ${d.currency} ${d.amountPaid.toStringAsFixed(0)}'
                      '  |  ${context.l10n.remainingDue}: ${d.currency} ${d.remainingBalance.toStringAsFixed(0)}',
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            _DistributorSection(delivery: d),
            if (_hasText(d.recipientName) || _hasText(d.recipientPhone)) ...[
              const SizedBox(height: AppSpacing.lg),
              _RecipientSection(delivery: d),
            ],
            const SizedBox(height: AppSpacing.lg),
            _RouteSection(delivery: d),
            const SizedBox(height: AppSpacing.lg),
            _RecordSection(delivery: d),
            if (_hasPricingDetails(d)) ...[
              const SizedBox(height: AppSpacing.lg),
              _PricingDetailsSection(delivery: d),
            ],
            if (_hasOperationalDetails(d)) ...[
              const SizedBox(height: AppSpacing.lg),
              _OperationsSection(delivery: d),
            ],
            const SizedBox(height: AppSpacing.lg),
            _TimelineSection(delivery: d),
            if (d.items != null && d.items!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              _ItemsSection(delivery: d),
            ],
            if (d.dispatcherTicket != null) ...[
              const SizedBox(height: AppSpacing.lg),
              _DispatcherTicketSection(
                ticket: d.dispatcherTicket!,
                dispatchedAt: d.dispatchedAt,
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            PaymentSummary(delivery: d),
            const SizedBox(height: AppSpacing.lg),
            if (d.payments == null && widget.onRefresh != null)
              _SurfaceCard(children: [
                _SectionTitle(
                  icon: Icons.payments_outlined,
                  title: context.l10n.paymentHistory,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (_loadingPaymentHistory)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  Text(context.l10n.couldNotLoadPayments),
                  TextButton(
                    onPressed: () {
                      setState(() => _loadingPaymentHistory = true);
                      _refresh();
                    },
                    child: Text(context.l10n.retry),
                  ),
                ],
              ])
            else
              _PaymentDetailsSection(delivery: d),
            if (widget.showDistributorPayment &&
                d.status == DeliveryStatus.pending_payment) ...[
              const SizedBox(height: AppSpacing.lg),
              PaymentActionSection(
                delivery: d,
                onRefresh: _refresh,
                onCheckStatus: _refreshLatestDelivery,
                manualPaymentPending:
                    _manualPaymentPending || d.manualPaymentPending,
                onManualPaymentPending: () {
                  if (mounted) {
                    setState(() => _manualPaymentPending = true);
                    _refresh();
                  }
                },
              ),
            ],
            if (widget.showDistributorVerification) ...[
              const SizedBox(height: AppSpacing.lg),
              _VerificationCodesSection(
                delivery: d,
                canIssueCodes: _canIssueVerification(d),
              ),
            ],
            if (widget.showManagerVerification) ...[
              const SizedBox(height: AppSpacing.lg),
              _ManagerVerificationCodeSection(delivery: d),
            ],
            if (_hasText(d.notes)) ...[
              const SizedBox(height: AppSpacing.lg),
              _NotesSection(notes: d.notes!.trim()),
            ],
            if (widget.extraSections.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              ...widget.extraSections,
            ],
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Verification codes section (Phase 12.3)
// ─────────────────────────────────────────────────────────────

class _VerificationCodesSection extends ConsumerStatefulWidget {
  final Delivery delivery;
  final bool canIssueCodes;

  const _VerificationCodesSection({
    required this.delivery,
    required this.canIssueCodes,
  });

  @override
  ConsumerState<_VerificationCodesSection> createState() =>
      _VerificationCodesSectionState();
}

class _VerificationCodesSectionState
    extends ConsumerState<_VerificationCodesSection> {
  VerificationIssueResult? _generatedCodes;
  bool _requiresReplacement = false;
  bool _loadingCodes = true;
  String? _lookupError;
  bool _isOpening = false;
  int _lookupRequest = 0;

  @override
  void initState() {
    super.initState();
    _loadStoredCodes(showLoading: false);
  }

  @override
  void didUpdateWidget(covariant _VerificationCodesSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.delivery.id != widget.delivery.id) {
      _generatedCodes = null;
      _requiresReplacement = false;
      _lookupError = null;
      _loadingCodes = true;
      _loadStoredCodes(showLoading: false);
    } else if (!identical(oldWidget.delivery, widget.delivery)) {
      if (_generatedCodes == null) {
        _loadingCodes = true;
      }
      _loadStoredCodes(showLoading: false);
    }
  }

  Future<void> _loadStoredCodes({bool showLoading = true}) async {
    final request = ++_lookupRequest;
    if (showLoading && mounted) {
      setState(() {
        _loadingCodes = true;
        _lookupError = null;
      });
    }

    final result = await ref
        .read(deliveryRepositoryProvider)
        .getVerificationCodes(widget.delivery.id);
    if (!mounted || request != _lookupRequest) return;

    result.fold(
      onSuccess: (snapshot) => setState(() {
        _generatedCodes = snapshot.result;
        _requiresReplacement = snapshot.requiresReplacement;
        _lookupError = null;
        _loadingCodes = false;
      }),
      onFailure: (failure) => setState(() {
        _lookupError = failure.message;
        _loadingCodes = false;
      }),
    );
  }

  void _cacheCodes(VerificationIssueResult codes) {
    if (!mounted) return;
    setState(() {
      _generatedCodes = codes;
      _requiresReplacement = false;
      _lookupError = null;
      _loadingCodes = false;
    });
  }

  Future<void> _showCodes() async {
    if (_isOpening ||
        (_loadingCodes && _generatedCodes == null) ||
        (_lookupError != null && _generatedCodes == null)) {
      return;
    }
    setState(() => _isOpening = true);

    try {
      final result = await VerificationCodesSheet.show(
        context,
        widget.delivery,
        initialResult: _generatedCodes,
        onGenerated: _cacheCodes,
      );
      if (mounted && result != null) {
        _cacheCodes(result);
      }
    } finally {
      if (mounted) setState(() => _isOpening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_generatedCodes == null &&
        !_loadingCodes &&
        _lookupError == null &&
        !_requiresReplacement &&
        !widget.canIssueCodes) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.info, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lock_outline_rounded,
                size: 18,
                color: AppColors.info,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                context.l10n.handoverVerification,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.l10n.codesAreStoredSecurelySoTheyRemainAvailableAfter,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          if (_generatedCodes != null) ...[
            const SizedBox(height: AppSpacing.md),
            VerificationCodesDisplay(result: _generatedCodes!),
          ],
          if (_requiresReplacement && _generatedCodes == null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              context.l10n.previousCodesAreNoLongerRecoverableGenerateANew,
            ),
          ],
          if (_lookupError != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              _lookupError!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: context.l10n.retrySavedCodeCheck,
              onPressed: _loadStoredCodes,
              variant: AppButtonVariant.secondary,
            ),
          ],
          if (_loadingCodes && _generatedCodes == null) ...[
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: context.l10n.checkingSavedCodes,
              onPressed: null,
              isLoading: true,
              variant: AppButtonVariant.secondary,
            ),
          ] else if (_generatedCodes != null) ...[
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: context.l10n.viewGeneratedCodes,
              icon: Icons.visibility_rounded,
              onPressed: _showCodes,
              variant: AppButtonVariant.secondary,
            ),
          ] else if (_lookupError == null && widget.canIssueCodes) ...[
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: _requiresReplacement
                  ? context.l10n.generateReplacementCodes
                  : context.l10n.generateVerificationCodes,
              icon: Icons.vpn_key_rounded,
              onPressed: _showCodes,
              variant: AppButtonVariant.secondary,
            ),
          ],
        ],
      ),
    );
  }
}

class _ManagerVerificationCodeSection extends ConsumerStatefulWidget {
  final Delivery delivery;

  const _ManagerVerificationCodeSection({required this.delivery});

  @override
  ConsumerState<_ManagerVerificationCodeSection> createState() =>
      _ManagerVerificationCodeSectionState();
}

class _ManagerVerificationCodeSectionState
    extends ConsumerState<_ManagerVerificationCodeSection> {
  ManagerVerificationCodeSnapshot? _snapshot;
  bool _loading = true;
  String? _error;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _load(showLoading: false);
  }

  @override
  void didUpdateWidget(covariant _ManagerVerificationCodeSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.delivery, widget.delivery)) {
      _load(showLoading: false);
    }
  }

  Future<void> _load({bool showLoading = true}) async {
    final requestId = ++_requestId;
    if (showLoading && mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }

    final result = await ref
        .read(deliveryRepositoryProvider)
        .getManagerVerificationCode(widget.delivery.id);
    if (!mounted || requestId != _requestId) return;

    result.fold(
      onSuccess: (snapshot) => setState(() {
        _snapshot = snapshot;
        _error = null;
        _loading = false;
      }),
      onFailure: (failure) => setState(() {
        _error = failure.message;
        _loading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final code = _snapshot?.managerCode;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.info, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.verified_user_outlined,
                size: 18,
                color: AppColors.info,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                context.l10n.managerVerification,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else if (_error != null) ...[
            Text(
              _error!,
              style: text.bodySmall?.copyWith(color: AppColors.error),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: context.l10n.retryManagerCodeCheck,
              onPressed: _load,
              variant: AppButtonVariant.secondary,
            ),
          ] else if (code != null)
            _ManagerCodeDisplay(code: code)
          else
            Text(
              _snapshot?.requiresReplacement == true
                  ? context.l10n.theSavedManagerCodeCannotBeRetrievedAskThe
                  : context.l10n.noManagerCodeHasBeenGeneratedForThisDelivery,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
        ],
      ),
    );
  }
}

class _ManagerCodeDisplay extends StatelessWidget {
  final IssuedCode code;

  const _ManagerCodeDisplay({required this.code});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.managerCode,
                style: text.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.info,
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
        const SizedBox(height: AppSpacing.xs),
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
              tooltip: context.l10n.copyManagerCode,
              icon: const Icon(Icons.copy_rounded),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: code.code));
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(content: Text(context.l10n.managerCodeCopied)),
                    );
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Header
// ─────────────────────────────────────────────────────────────

class _HeaderCard extends StatelessWidget {
  final Delivery delivery;
  final bool manualPaymentPending;
  const _HeaderCard({
    required this.delivery,
    required this.manualPaymentPending,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _ServiceBadge(serviceType: delivery.serviceType),
              const Spacer(),
              DeliveryStatusChip(status: delivery.status),
            ],
          ),
          if (manualPaymentPending) ...[
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.warningSurface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(
                    color: AppColors.warning.withValues(alpha: 0.35)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.hourglass_top_rounded,
                      size: 16, color: AppColors.warning),
                  const SizedBox(width: AppSpacing.xs),
                  Text(context.l10n.manualPaymentPendingApproval),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Text(
            delivery.trackingId,
            style: text.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            _formatDateRange(delivery),
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurfaceMuted,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateRange(Delivery d) {
    final created = d.createdAt;
    if (created == null) return '';
    return messages.createdOn(messages.formatDate(created));
  }
}

class _ServiceBadge extends StatelessWidget {
  final ServiceType serviceType;
  const _ServiceBadge({required this.serviceType});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (serviceType) {
      ServiceType.receive => (Icons.call_received_rounded, AppColors.primary),
      ServiceType.send => (Icons.call_made_rounded, AppColors.accent),
      ServiceType.regional => (Icons.local_shipping_rounded, AppColors.info),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: AppSpacing.xxs),
        Text(
          serviceType.displayLabel,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Timeline
// ─────────────────────────────────────────────────────────────

class _TimelineSection extends StatelessWidget {
  final Delivery delivery;
  const _TimelineSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final events = <_TimelineEvent>[];
    final d = delivery;

    if (d.assignedAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.assigned,
        timestamp: d.assignedAt!,
        isComplete: true,
      ));
    }
    if (d.acceptedAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.accepted,
        timestamp: d.acceptedAt!,
        isComplete: true,
      ));
    }
    if (d.pickedUpAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.pickedUp,
        timestamp: d.pickedUpAt!,
        isComplete: true,
      ));
    }
    if (d.dispatchedAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.dispatched,
        timestamp: d.dispatchedAt!,
        isComplete: true,
      ));
    }
    if (d.deliveredAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.delivered,
        timestamp: d.deliveredAt!,
        isComplete: true,
      ));
    }
    if (d.cancelledAt != null) {
      events.add(_TimelineEvent(
        label: context.l10n.cancelled,
        timestamp: d.cancelledAt!,
        isComplete: true,
        isCancelled: true,
      ));
    }

    if (events.isEmpty) return const SizedBox.shrink();

    return _SurfaceCard(
      children: [
        _SectionTitle(
            icon: Icons.timeline_rounded, title: context.l10n.progress),
        const SizedBox(height: AppSpacing.xs),
        ...events.map((e) => _TimelineRow(event: e)),
      ],
    );
  }
}

class _TimelineEvent {
  final String label;
  final DateTime timestamp;
  final bool isComplete;
  final bool isCancelled;

  const _TimelineEvent({
    required this.label,
    required this.timestamp,
    required this.isComplete,
    this.isCancelled = false,
  });
}

class _TimelineRow extends StatelessWidget {
  final _TimelineEvent event;
  const _TimelineRow({required this.event});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = event.isCancelled ? AppColors.error : AppColors.success;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            event.isCancelled
                ? Icons.cancel_rounded
                : Icons.check_circle_rounded,
            size: 16,
            color: color,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              event.label,
              style: text.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            _formatTimestamp(event.timestamp),
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurfaceMuted,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    return messages.formatMonthDayTime(dt);
  }
}

// ─────────────────────────────────────────────────────────────
// Route
// ─────────────────────────────────────────────────────────────

class _RouteSection extends StatelessWidget {
  final Delivery delivery;
  const _RouteSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(children: [
      _SectionTitle(icon: Icons.place_rounded, title: context.l10n.route),
      const SizedBox(height: AppSpacing.sm),
      _RouteRow(
        icon: Icons.storefront_rounded,
        label: context.l10n.pickup,
        value: _pickupLine(),
      ),
      const SizedBox(height: AppSpacing.xs),
      _RouteRow(
        icon: Icons.location_on_rounded,
        label: context.l10n.destination,
        value: _destinationLine(),
      ),
      if (delivery.isRegional && _hasText(delivery.destinationBusStop)) ...[
        const SizedBox(height: AppSpacing.xs),
        _RouteRow(
          icon: Icons.directions_bus_rounded,
          label: context.l10n.busStopName,
          value: delivery.destinationBusStop!,
        ),
      ],
      if (delivery.pickupLatitude != null &&
          delivery.pickupLongitude != null) ...[
        const SizedBox(height: AppSpacing.xs),
        _RouteRow(
          icon: Icons.my_location_rounded,
          label: context.l10n.pickupCoordinates,
          value: '${delivery.pickupLatitude}, ${delivery.pickupLongitude}',
        ),
      ],
      if (delivery.destinationLatitude != null &&
          delivery.destinationLongitude != null) ...[
        const SizedBox(height: AppSpacing.xs),
        _RouteRow(
          icon: Icons.my_location_rounded,
          label: context.l10n.destinationCoordinates,
          value:
              '${delivery.destinationLatitude}, ${delivery.destinationLongitude}',
        ),
      ],
    ]);
  }

  String _pickupLine() {
    final d = delivery;
    final parts = <String>[
      if (d.pickupBranchName?.trim().isNotEmpty == true)
        d.pickupBranchName!.trim(),
      if (d.pickupAddress?.trim().isNotEmpty == true) d.pickupAddress!.trim(),
      if (d.pickupBranchAddress?.trim().isNotEmpty == true &&
          d.pickupBranchAddress!.trim() != d.pickupAddress?.trim())
        d.pickupBranchAddress!.trim(),
    ];
    if (parts.isNotEmpty) {
      return parts.join(' · ');
    }
    return d.pickupBranchId == null
        ? '—'
        : messages.branchLabel(d.pickupBranchId!);
  }

  String _destinationLine() {
    final d = delivery;
    final parts = <String>[
      if (d.destinationAddress?.trim().isNotEmpty == true)
        d.destinationAddress!.trim(),
      if (d.destinationRegion?.trim().isNotEmpty == true)
        d.destinationRegion!.trim(),
      if (d.destinationDistrict?.trim().isNotEmpty == true)
        d.destinationDistrict!.trim(),
    ];
    return parts.isEmpty ? '—' : parts.join(' · ');
  }
}

class _RouteRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _RouteRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: AppSpacing.xs),
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurfaceMuted,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: text.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Contacts
// ─────────────────────────────────────────────────────────────

class _DistributorSection extends StatelessWidget {
  final Delivery delivery;
  const _DistributorSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final distributorPhone = delivery.distributorPhone?.trim();
    final pickupPhone = delivery.pickupContactPhone?.trim();
    final showPickupPhone = pickupPhone != null &&
        pickupPhone.isNotEmpty &&
        pickupPhone != distributorPhone;

    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.storefront_rounded,
        title: context.l10n.distributor,
      ),
      const SizedBox(height: AppSpacing.sm),
      _KeyValueRow(
        label: context.l10n.distributorId,
        value: '#${delivery.distributorId}',
      ),
      if (_hasText(delivery.distributorName))
        _KeyValueRow(
          label: context.l10n.name,
          value: delivery.distributorName!.trim(),
        ),
      if (distributorPhone != null && distributorPhone.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.xs),
        _PhoneCallButton(
          keyName: 'distributor',
          label: context.l10n.callDistributor,
          phone: distributorPhone,
        ),
      ],
      if (showPickupPhone) ...[
        const SizedBox(height: AppSpacing.xs),
        _PhoneCallButton(
          keyName: 'pickup-contact',
          label: context.l10n.callPickupContact,
          phone: pickupPhone,
        ),
      ],
    ]);
  }
}

class _RecipientSection extends StatelessWidget {
  final Delivery delivery;
  const _RecipientSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(children: [
      _SectionTitle(icon: Icons.person_rounded, title: context.l10n.recipient),
      const SizedBox(height: AppSpacing.sm),
      if (_hasText(delivery.recipientName))
        _KeyValueRow(label: context.l10n.name, value: delivery.recipientName!),
      if (delivery.recipientPhone?.trim().isNotEmpty == true) ...[
        if (_hasText(delivery.recipientName))
          const SizedBox(height: AppSpacing.xs),
        _PhoneCallButton(
          keyName: 'recipient',
          label: context.l10n.callRecipient,
          phone: delivery.recipientPhone!.trim(),
        ),
      ],
    ]);
  }
}

class _PhoneCallButton extends StatelessWidget {
  final String keyName;
  final String label;
  final String phone;

  const _PhoneCallButton({
    required this.keyName,
    required this.label,
    required this.phone,
  });

  Future<void> _call(BuildContext context) async {
    try {
      final opened = await launchPhoneCall(phone);
      if (!opened && context.mounted) {
        _showCallFailure(context);
      }
    } catch (_) {
      if (context.mounted) {
        _showCallFailure(context);
      }
    }
  }

  void _showCallFailure(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenThePhoneDialer)),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: OutlinedButton.icon(
        key: Key('call-phone-$keyName'),
        onPressed: () => _call(context),
        icon: const Icon(Icons.call_rounded, size: 18),
        label: Text(
          phone,
          overflow: TextOverflow.ellipsis,
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.border),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  final String label;
  final String value;

  const _KeyValueRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: text.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Delivery records and operational details
// ─────────────────────────────────────────────────────────────

class _RecordSection extends StatelessWidget {
  final Delivery delivery;

  const _RecordSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final branch = delivery.pickupBranchName?.trim();
    final branchValue = branch?.isNotEmpty == true
        ? '$branch${delivery.pickupBranchId == null ? '' : ' (#${delivery.pickupBranchId})'}'
        : delivery.pickupBranchId == null
            ? context.l10n.personalPickup
            : '#${delivery.pickupBranchId}';

    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.receipt_long_rounded,
        title: context.l10n.deliveryRecord,
      ),
      const SizedBox(height: AppSpacing.sm),
      _KeyValueRow(label: context.l10n.recordId, value: '#${delivery.id}'),
      _KeyValueRow(
          label: context.l10n.orderIdLabel, value: delivery.trackingId),
      _KeyValueRow(
          label: context.l10n.service,
          value: delivery.serviceType.displayLabel),
      _KeyValueRow(
          label: context.l10n.currentStatus,
          value: delivery.status.displayLabel),
      _KeyValueRow(
        label: context.l10n.distributorId,
        value: '#${delivery.distributorId}',
      ),
      _KeyValueRow(label: context.l10n.pickupBranch, value: branchValue),
      _KeyValueRow(
        label: context.l10n.created,
        value: _formatDateTime(context, delivery.createdAt),
      ),
      if (delivery.updatedAt != null)
        _KeyValueRow(
          label: context.l10n.lastUpdated,
          value: _formatDateTime(context, delivery.updatedAt),
        ),
      if (delivery.deletedAt != null)
        _KeyValueRow(
          label: context.l10n.archived,
          value: _formatDateTime(context, delivery.deletedAt),
        ),
      if (delivery.manualPaymentPending)
        _KeyValueRow(
          label: context.l10n.paymentReview,
          value: context.l10n.manualPaymentPendingApproval,
        ),
    ]);
  }
}

class _PricingDetailsSection extends StatelessWidget {
  final Delivery delivery;

  const _PricingDetailsSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.calculate_outlined,
        title: context.l10n.pricingCalculation,
      ),
      const SizedBox(height: AppSpacing.sm),
      if (delivery.distanceKm != null)
        _KeyValueRow(
          label: context.l10n.distance,
          value: '${delivery.distanceKm!.toStringAsFixed(1)} km',
        ),
      if (delivery.ratePerKm != null)
        _KeyValueRow(
          label: context.l10n.ratePerKilometre,
          value: _formatMoney(delivery.ratePerKm, delivery.currency),
        ),
      if (delivery.minimumFee != null)
        _KeyValueRow(
          label: context.l10n.minimumFee,
          value: _formatMoney(delivery.minimumFee, delivery.currency),
        ),
      if (delivery.roundingIncrement != null)
        _KeyValueRow(
          label: context.l10n.roundingIncrement,
          value: _formatMoney(
            delivery.roundingIncrement!.toDouble(),
            delivery.currency,
          ),
        ),
      if (delivery.calculatedFee != null)
        _KeyValueRow(
          label: context.l10n.calculatedFee,
          value: _formatMoney(delivery.calculatedFee, delivery.currency),
        ),
    ]);
  }
}

class _PaymentDetailsSection extends StatelessWidget {
  final Delivery delivery;

  const _PaymentDetailsSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final payments = delivery.paymentHistory;

    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.payments_outlined,
        title: context.l10n.paymentHistory,
      ),
      const SizedBox(height: AppSpacing.sm),
      _KeyValueRow(
        label: context.l10n.orderTotal,
        value: _formatMoney(delivery.totalAmount, delivery.currency),
      ),
      _KeyValueRow(
        label: context.l10n.totalPaid,
        value: _formatMoney(delivery.totalPaid, delivery.currency),
      ),
      _KeyValueRow(
        label: context.l10n.remainingDue,
        value: _formatMoney(delivery.remainingBalance, delivery.currency),
      ),
      const SizedBox(height: AppSpacing.sm),
      const Divider(height: 1),
      if (payments.isEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        Text(context.l10n.noPayments),
      ],
      for (var i = 0; i < payments.length; i++) ...[
        const SizedBox(height: AppSpacing.md),
        _PaymentHistoryItem(payment: payments[i]),
        if (i < payments.length - 1) ...[
          const SizedBox(height: AppSpacing.sm),
          const Divider(height: 1),
        ],
      ],
    ]);
  }
}

class _PaymentHistoryItem extends StatelessWidget {
  final payment_model.Payment payment;

  const _PaymentHistoryItem({required this.payment});

  @override
  Widget build(BuildContext context) {
    final method = payment.paymentMethod;
    final destination = [
      if (_hasText(method?.paymentNumber)) method!.paymentNumber!.trim(),
      if (_hasText(method?.paymentName)) method!.paymentName!.trim(),
    ].join(' — ');
    final rejected = payment.status == payment_model.PaymentStatus.failed &&
        (payment.method == payment_model.PaymentMethod.cash ||
            payment.method == payment_model.PaymentMethod.manual);
    final label = switch (payment.status) {
      payment_model.PaymentStatus.completed =>
        payment.method == payment_model.PaymentMethod.clickpesa
            ? context.l10n.paid
            : context.l10n.approved,
      payment_model.PaymentStatus.pending ||
      payment_model.PaymentStatus.processing =>
        context.l10n.pending,
      payment_model.PaymentStatus.failed when rejected =>
        context.l10n.paymentRejectedBadge,
      _ => payment.statusLabel,
    };
    final color = switch (payment.status) {
      payment_model.PaymentStatus.completed => AppColors.success,
      payment_model.PaymentStatus.pending ||
      payment_model.PaymentStatus.processing =>
        AppColors.warning,
      _ => AppColors.error,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                payment.amountLabel,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Text(label, style: TextStyle(color: color, fontSize: 12)),
            ),
          ],
        ),
        _KeyValueRow(label: context.l10n.method, value: payment.methodLabel),
        _KeyValueRow(
          label: payment.status == payment_model.PaymentStatus.completed
              ? context.l10n.paidAt
              : payment.status == payment_model.PaymentStatus.failed
                  ? context.l10n.failedAt
                  : context.l10n.created,
          value: _formatDateTime(
            context,
            payment.paidAt ?? payment.failedAt ?? payment.initiatedAt,
          ),
        ),
        if (destination.isNotEmpty)
          _KeyValueRow(label: context.l10n.payTo, value: destination),
        if (_hasText(payment.payerName))
          _KeyValueRow(
            label: context.l10n.payer,
            value: payment.payerName!.trim(),
          ),
        if (_hasText(payment.paymentReference))
          _KeyValueRow(
            label: context.l10n.paymentReference,
            value: payment.paymentReference!.trim(),
          ),
        if ((rejected ||
                payment.method == payment_model.PaymentMethod.clickpesa) &&
            _hasText(payment.failureReason))
          _KeyValueRow(
            label: context.l10n.reason,
            value: payment.failureReason!.trim(),
          ),
      ],
    );
  }
}

class _OperationsSection extends StatelessWidget {
  final Delivery delivery;

  const _OperationsSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[];
    final riderName = delivery.riderName?.trim();
    if (riderName?.isNotEmpty == true || delivery.riderId != null) {
      final riderValue = riderName?.isNotEmpty == true
          ? '$riderName${delivery.riderId == null ? '' : ' (#${delivery.riderId})'}'
          : '#${delivery.riderId}';
      rows.add((
        context.l10n.assignedRider,
        riderValue,
      ));
    }
    if (delivery.assignedAt != null) {
      rows.add((
        context.l10n.assignedAt,
        _formatDateTime(context, delivery.assignedAt),
      ));
    }
    if (delivery.assignmentExpiresAt != null) {
      rows.add((
        context.l10n.assignmentExpires,
        _formatDateTime(context, delivery.assignmentExpiresAt),
      ));
    }
    if (delivery.acceptedAt != null) {
      rows.add((
        context.l10n.acceptedAt,
        _formatDateTime(context, delivery.acceptedAt),
      ));
    }
    if (delivery.pickedUpAt != null) {
      rows.add((
        context.l10n.pickedUpAt,
        _formatDateTime(context, delivery.pickedUpAt),
      ));
    }
    if (delivery.deliveredAt != null) {
      rows.add((
        context.l10n.deliveredAt,
        _formatDateTime(context, delivery.deliveredAt),
      ));
    }
    if (delivery.dispatcherId != null) {
      rows.add((context.l10n.dispatcherId, '#${delivery.dispatcherId}'));
    }
    if (delivery.dispatchedAt != null) {
      rows.add((
        context.l10n.dispatchedAt,
        _formatDateTime(context, delivery.dispatchedAt),
      ));
    }
    if (_hasText(delivery.batchId)) {
      rows.add((context.l10n.batchId, delivery.batchId!.trim()));
    }
    if (delivery.batchWindowStart != null) {
      rows.add((
        context.l10n.batchWindowStarts,
        _formatDateTime(context, delivery.batchWindowStart),
      ));
    }
    if (delivery.batchWindowEnd != null) {
      rows.add((
        context.l10n.batchWindowEnds,
        _formatDateTime(context, delivery.batchWindowEnd),
      ));
    }
    if (_hasText(delivery.assignmentGroupId)) {
      rows.add(
          (context.l10n.assignmentGroup, delivery.assignmentGroupId!.trim()));
    }
    if (delivery.hoursAtBranch != null) {
      rows.add((
        context.l10n.timeAtBranch,
        context.l10n.durationHours(delivery.hoursAtBranch!)
      ));
    }
    if (delivery.cancelledAt != null) {
      rows.add((
        context.l10n.cancelledAt,
        _formatDateTime(context, delivery.cancelledAt),
      ));
    }
    if (delivery.cancelledBy != null) {
      rows.add((context.l10n.cancelledByUserId, '#${delivery.cancelledBy}'));
    }
    if (_hasText(delivery.cancellationReason)) {
      rows.add((
        context.l10n.cancellationReason,
        delivery.cancellationReason!.trim()
      ));
    }

    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.manage_history_rounded,
        title: context.l10n.assignmentActivity,
      ),
      const SizedBox(height: AppSpacing.sm),
      for (final (label, value) in rows)
        _KeyValueRow(label: label, value: value),
    ]);
  }
}

class _DispatcherTicketSection extends StatelessWidget {
  final DispatcherTicket ticket;
  final DateTime? dispatchedAt;

  const _DispatcherTicketSection({
    required this.ticket,
    required this.dispatchedAt,
  });

  @override
  Widget build(BuildContext context) {
    final dispatcher = ticket.dispatcherName?.trim();
    final issuedAt = ticket.issuedAt ?? dispatchedAt ?? ticket.createdAt;

    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.confirmation_number_rounded,
        title: context.l10n.providerDispatch,
      ),
      const SizedBox(height: AppSpacing.sm),
      _KeyValueRow(label: context.l10n.ticketRecordId, value: '#${ticket.id}'),
      _KeyValueRow(label: context.l10n.provider, value: ticket.providerName),
      _KeyValueRow(
        label: context.l10n.providerType,
        value: ticket.providerTypeLabel,
      ),
      _KeyValueRow(
        label: context.l10n.ticketNumber,
        value: _hasText(ticket.ticketNumber)
            ? ticket.ticketNumber!.trim()
            : context.l10n.notEntered,
      ),
      _KeyValueRow(label: context.l10n.routeFrom, value: ticket.routeFrom),
      _KeyValueRow(label: context.l10n.routeTo, value: ticket.routeTo),
      _KeyValueRow(
        label: context.l10n.transportFare,
        value: _formatMoney(ticket.transportFare, ticket.currency),
      ),
      _KeyValueRow(
        label: context.l10n.recordedBy,
        value: dispatcher?.isNotEmpty == true
            ? '$dispatcher (#${ticket.dispatcherId})'
            : context.l10n.managerLabel(ticket.dispatcherId),
      ),
      _KeyValueRow(
        label: context.l10n.dispatchTime,
        value: _formatDateTime(context, issuedAt),
      ),
      _KeyValueRow(
        label: context.l10n.providerConfirmation,
        value: ticket.providerConfirmedAt == null
            ? context.l10n.notConfirmed
            : _formatDateTime(context, ticket.providerConfirmedAt),
      ),
      if (ticket.providerConfirmedBy != null)
        _KeyValueRow(
          label: context.l10n.confirmedByUserId,
          value: '#${ticket.providerConfirmedBy}',
        ),
      if (_hasText(ticket.ticketImagePath))
        _KeyValueRow(
          label: context.l10n.ticketImage,
          value: context.l10n.attachmentRecorded,
        ),
      if (_hasText(ticket.notes))
        _KeyValueRow(
          label: context.l10n.dispatchNotes,
          value: ticket.notes!.trim(),
        ),
      if (ticket.updatedAt != null)
        _KeyValueRow(
          label: context.l10n.ticketRecordUpdated,
          value: _formatDateTime(context, ticket.updatedAt),
        ),
    ]);
  }
}

bool _hasText(String? value) => value?.trim().isNotEmpty == true;

String _formatMoney(double? amount, String currency) {
  if (amount == null) return messages.notRecorded;
  return '$currency ${amount.toStringAsFixed(0)}';
}

String _formatDateTime(BuildContext context, DateTime? value) {
  if (value == null) return context.l10n.notRecorded;
  final localValue = value.toLocal();
  final date = MaterialLocalizations.of(context).formatMediumDate(localValue);
  final time = MaterialLocalizations.of(context).formatTimeOfDay(
    TimeOfDay.fromDateTime(localValue),
  );
  return context.l10n.at(date, time);
}

// ─────────────────────────────────────────────────────────────
// Items
// ─────────────────────────────────────────────────────────────

class _ItemsSection extends StatelessWidget {
  final Delivery delivery;
  const _ItemsSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(children: [
      _SectionTitle(
        icon: Icons.inventory_2_rounded,
        title: context.l10n.items(delivery.items!.length),
      ),
      const SizedBox(height: AppSpacing.sm),
      ...delivery.items!.map((item) => _ItemRow(item: item)),
    ]);
  }
}

class _ItemRow extends StatelessWidget {
  final DeliveryItem item;
  const _ItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final itemLabel = item.isExgoReference
        ? context.l10n.orderIdWithValue(item.exgoOrderId!)
        : item.displayLabel;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.check_box_outlined,
                size: 14,
                color: AppColors.onSurfaceMuted,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  itemLabel,
                  style: text.bodyMedium,
                ),
              ),
              if (_hasText(item.productCode))
                Text(
                  item.productCode!,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                    fontFamily: 'monospace',
                  ),
                ),
            ],
          ),
          if (_hasText(item.notes))
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.lg,
                top: AppSpacing.xxs,
              ),
              child: Text(
                item.notes!,
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Notes
// ─────────────────────────────────────────────────────────────

class _NotesSection extends StatelessWidget {
  final String notes;
  const _NotesSection({required this.notes});

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(children: [
      _SectionTitle(
          icon: Icons.sticky_note_2_rounded, title: context.l10n.notes),
      const SizedBox(height: AppSpacing.xs),
      Text(notes, style: Theme.of(context).textTheme.bodyMedium),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────
// Shared
// ─────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: AppSpacing.xs),
        Text(
          title,
          style: text.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SurfaceCard extends StatelessWidget {
  final List<Widget> children;
  const _SurfaceCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
