import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/branch_operating_hours.dart';
import '../../../../../data/models/branch.dart';
import '../../../../../data/models/delivery.dart';
import '../../../../../data/models/delivery_input.dart';
import '../../../../../shared/providers/repository_providers.dart';
import '../../../../../widgets/widgets.dart';
import '../../providers/distributor_dashboard_providers.dart';
import '../../widgets/branch_office_hours_widgets.dart';
import '../widgets/wizard_bottom_bar.dart';

/// Step 4: review + submit.
///
/// Loads a price preview from the backend on init. Shows the breakdown.
/// On submit, calls `create()`; on success, invalidates the dashboard
/// provider and pops the wizard with the new delivery.
class ReceiveReviewStep extends ConsumerStatefulWidget {
  final Branch branch;
  final List<DeliveryItemInput> items;
  final String pickupContactPhone;
  final String destinationAddress;
  final double destinationLatitude;
  final double destinationLongitude;
  final VoidCallback onBack;

  const ReceiveReviewStep({
    super.key,
    required this.branch,
    required this.items,
    required this.pickupContactPhone,
    required this.destinationAddress,
    required this.destinationLatitude,
    required this.destinationLongitude,
    required this.onBack,
  });

  @override
  ConsumerState<ReceiveReviewStep> createState() => _ReceiveReviewStepState();
}

class _ReceiveReviewStepState extends ConsumerState<ReceiveReviewStep> {
  PricePreviewResult? _preview;
  Failure? _previewError;
  bool _loadingPreview = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _loadPreview();
  }

  Future<void> _loadPreview() async {
    setState(() {
      _loadingPreview = true;
      _previewError = null;
    });
    final repo = ref.read(deliveryRepositoryProvider);
    final result = await repo.pricePreview(
      PricePreviewInput(
        serviceType: ServiceType.receive,
        pickupBranchId: widget.branch.id,
        destinationLatitude: widget.destinationLatitude,
        destinationLongitude: widget.destinationLongitude,
        applyReward: false, // Discounts land in Phase 13
      ),
    );
    if (!mounted) return;
    result.fold(
      onSuccess: (preview) => setState(() {
        _preview = preview;
        _loadingPreview = false;
      }),
      onFailure: (failure) => setState(() {
        _previewError = failure;
        _loadingPreview = false;
      }),
    );
  }

  Future<void> _submit() async {
    if (_preview == null) return;
    if (!BranchOperatingHours.acceptsRequests(widget.branch)) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content:
              Text(messages.thisBranchIsCurrentlyClosedForDeliveryRequests),
          backgroundColor: AppColors.error,
        ));
      setState(() {});
      return;
    }
    setState(() => _submitting = true);

    final repo = ref.read(deliveryRepositoryProvider);
    final result = await repo.create(
      CreateDeliveryInput(
        serviceType: ServiceType.receive,
        items: widget.items,
        pickupBranchId: widget.branch.id,
        pickupContactPhone: widget.pickupContactPhone,
        destinationAddress: widget.destinationAddress,
        destinationLatitude: widget.destinationLatitude,
        destinationLongitude: widget.destinationLongitude,
      ),
    );

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (delivery) {
        ref.invalidate(distributorDashboardProvider);
        Navigator.of(context).pop<Delivery>(delivery);
      },
      onFailure: (failure) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(
            content: Text(failure.message),
            backgroundColor: AppColors.error,
          ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final officeOpen = BranchOperatingHours.acceptsRequests(widget.branch);
    return Column(
      children: [
        if (!officeOpen)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenH,
              AppSpacing.xs,
              AppSpacing.screenH,
              0,
            ),
            child: BranchOfficeHoursStatus(branch: widget.branch),
          ),
        Expanded(
          child: _loadingPreview
              ? LoadingView(message: context.l10n.computingDeliveryFee)
              : _previewError != null
                  ? ErrorView(
                      message: _previewError!.message,
                      onRetry: _loadPreview,
                    )
                  : _ReviewContent(
                      branch: widget.branch,
                      items: widget.items,
                      pickupContactPhone: widget.pickupContactPhone,
                      destinationAddress: widget.destinationAddress,
                      destinationLatitude: widget.destinationLatitude,
                      destinationLongitude: widget.destinationLongitude,
                      preview: _preview!,
                    ),
        ),
        WizardBottomBar(
          onBack: _submitting ? null : widget.onBack,
          nextLabel: context.l10n.submitPay,
          onNext:
              _preview == null || _submitting || !officeOpen ? null : _submit,
          isLoading: _submitting,
        ),
      ],
    );
  }
}

class _ReviewContent extends StatelessWidget {
  final Branch branch;
  final List<DeliveryItemInput> items;
  final String pickupContactPhone;
  final String destinationAddress;
  final double destinationLatitude;
  final double destinationLongitude;
  final PricePreviewResult preview;

  const _ReviewContent({
    required this.branch,
    required this.items,
    required this.pickupContactPhone,
    required this.destinationAddress,
    required this.destinationLatitude,
    required this.destinationLongitude,
    required this.preview,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenH),
      children: [
        // ─── Pickup ─────────────────────────────────────────
        _Surface(
          title: context.l10n.pickup,
          icon: Icons.store_outlined,
          children: [
            Text(
              branch.name,
              style: text.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              branch.address,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Icon(
                  Icons.phone_outlined,
                  size: 14,
                  color: AppColors.onSurfaceMuted,
                ),
                const SizedBox(width: AppSpacing.xxs),
                Text(
                  pickupContactPhone,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),

        // ─── Destination ───────────────────────────────────
        _Surface(
          title: context.l10n.deliverTo,
          icon: Icons.location_on_outlined,
          children: [
            Text(
              destinationAddress,
              style: text.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${destinationLatitude.toStringAsFixed(5)}, '
              '${destinationLongitude.toStringAsFixed(5)}',
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),

        // ─── Items ─────────────────────────────────────────
        _Surface(
          title: context.l10n.items(items.length),
          icon: Icons.inventory_2_outlined,
          children: [
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
                child: Text(
                  item.exgoOrderId != null
                      ? 'EXGO ${item.exgoOrderId}'
                      : '${item.quantity ?? 1} × ${item.productName}'
                          '${item.productCode != null ? ' · ${item.productCode}' : ''}',
                  style: text.bodySmall,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),

        // ─── Price breakdown ───────────────────────────────
        _Surface(
          title: context.l10n.price,
          icon: Icons.payments_outlined,
          children: [
            _PriceRow(
              label: context.l10n.odsDeliveryFee,
              value: context.l10n.tzs(preview.odsDeliveryFee.toStringAsFixed(0)),
            ),
            if (preview.hasDiscount) ...[
              const SizedBox(height: AppSpacing.xxs),
              _PriceRow(
                label: preview.discountReason ?? context.l10n.discount,
                value: '-TZS ${preview.discountAmount.toStringAsFixed(0)}',
                isDiscount: true,
              ),
            ],
            const Divider(height: AppSpacing.lg),
            _PriceRow(
              label: context.l10n.total,
              value: preview.totalLabel,
              isBold: true,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.l10n.youWillBeRedirectedToPaymentAfterSubmitting,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Surface extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _Surface({
    required this.title,
    required this.icon,
    required this.children,
  });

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
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ...children,
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool isDiscount;

  const _PriceRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isDiscount = false,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: text.bodyMedium?.copyWith(
              color: AppColors.onSurfaceMuted,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
        Text(
          value,
          style: text.bodyMedium?.copyWith(
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: isDiscount ? AppColors.success : null,
          ),
        ),
      ],
    );
  }
}
