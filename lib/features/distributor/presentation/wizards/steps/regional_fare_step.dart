import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../data/models/delivery.dart';
import '../../../../../data/models/delivery_input.dart';
import '../../../../../shared/providers/repository_providers.dart';
import '../widgets/wizard_bottom_bar.dart';

/// Regional step: show the manager-configured ODS fee and transport notice.
class RegionalFareStep extends ConsumerStatefulWidget {
  final int pickupBranchId;
  final VoidCallback onSubmitted;
  final VoidCallback onBack;

  const RegionalFareStep({
    super.key,
    required this.pickupBranchId,
    required this.onSubmitted,
    required this.onBack,
  });

  @override
  ConsumerState<RegionalFareStep> createState() => _RegionalFareStepState();
}

class _RegionalFareStepState extends ConsumerState<RegionalFareStep> {
  final _odsFeeController = TextEditingController();
  Failure? _odsFeeError;
  bool _loadingOdsFee = true;

  @override
  void initState() {
    super.initState();
    _loadOdsFee();
  }

  @override
  void dispose() {
    _odsFeeController.dispose();
    super.dispose();
  }

  Future<void> _loadOdsFee() async {
    setState(() {
      _loadingOdsFee = true;
      _odsFeeError = null;
    });
    final result = await ref.read(deliveryRepositoryProvider).pricePreview(
          PricePreviewInput(
            serviceType: ServiceType.regional,
            pickupBranchId: widget.pickupBranchId,
            applyReward: false,
          ),
        );
    if (!mounted) return;

    result.fold(
      onSuccess: (preview) => setState(() {
        _odsFeeController.text =
            'TZS ${preview.odsDeliveryFee.toStringAsFixed(0)}';
        _loadingOdsFee = false;
      }),
      onFailure: (failure) => setState(() {
        _odsFeeError = failure;
        _loadingOdsFee = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenH),
            children: [
              Text(
                'Transport fare',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                'Transport charges vary by bus or cargo provider. Agree '
                'the fare directly with them and pay outside the app.',
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // ─── Two-charge explanation ────────────────────
              _TwoChargeBanner(),
              const SizedBox(height: AppSpacing.lg),

              if (_loadingOdsFee)
                const LinearProgressIndicator()
              else if (_odsFeeError != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Could not load the ODS fee: ${_odsFeeError!.message}',
                      style: text.bodyMedium?.copyWith(color: AppColors.error),
                    ),
                    TextButton(
                      onPressed: _loadOdsFee,
                      child: const Text('Retry'),
                    ),
                  ],
                )
              else
                TextFormField(
                  controller: _odsFeeController,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'ODS delivery fee (TZS)',
                    prefixIcon: Icon(Icons.payments_outlined),
                    helperText:
                        'Set by the manager. This is the amount paid in the app.',
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
        WizardBottomBar(
          onBack: widget.onBack,
          nextLabel: 'Review',
          onNext: _loadingOdsFee || _odsFeeError != null
              ? null
              : widget.onSubmitted,
        ),
      ],
    );
  }
}

class _TwoChargeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.infoSurface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.info),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: AppColors.info,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'Two separate charges',
                style: text.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Regional delivery has two charges:\n'
            '• ODS delivery fee — set by the manager and paid in this app\n'
            '• Bus/cargo fare varies by provider. Agree the amount and pay '
            'the transport provider directly outside the app.',
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurface,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
