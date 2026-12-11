import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/pricing_config.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../providers/owner_settings_providers.dart';

/// Full-screen editor for the singleton pricing configuration.
///
/// Organised into Local, Regional, and Compensation sections. Existing
/// reward values stay in the full-replacement payload for API compatibility.
/// Save sends `PUT /owner/pricing-config` with all 16 fields (full replace).
class PricingConfigScreen extends ConsumerStatefulWidget {
  const PricingConfigScreen({super.key});

  @override
  ConsumerState<PricingConfigScreen> createState() =>
      _PricingConfigScreenState();
}

class _PricingConfigScreenState extends ConsumerState<PricingConfigScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _initialized = false;
  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  final Map<String, TextEditingController> _controllers = {};
  DispatcherCompensationModel _dispatcherModel =
      DispatcherCompensationModel.flatPerPackage;

  static const _numericFields = [
    'local_rate_per_km',
    'local_minimum_fee',
    'local_rounding_increment',
    'regional_base_fee',
    'regional_minimum_fee',
    'regional_rounding_increment',
    'rider_baseline_percent',
    'rider_bonus_percent',
    'dispatcher_flat_fee',
    'dispatcher_shift_allowance',
    'dispatcher_percent',
  ];

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _ensureInitialized(PricingConfig config) {
    if (_initialized) return;
    _initialized = true;
    for (final field in _numericFields) {
      _controllers[field] =
          TextEditingController(text: _initialText(field, config));
    }
    _dispatcherModel = config.dispatcherCompensationModel;
  }

  String _initialText(String field, PricingConfig c) {
    final v = _getFieldValue(field, c);
    if (v is double) {
      return v == v.truncateToDouble() ? v.toStringAsFixed(0) : v.toString();
    }
    return v.toString();
  }

  dynamic _getFieldValue(String field, PricingConfig c) => switch (field) {
        'local_rate_per_km' => c.localRatePerKm,
        'local_minimum_fee' => c.localMinimumFee,
        'local_rounding_increment' => c.localRoundingIncrement,
        'regional_base_fee' => c.regionalBaseFee,
        'regional_minimum_fee' => c.regionalMinimumFee,
        'regional_rounding_increment' => c.regionalRoundingIncrement,
        'rider_baseline_percent' => c.riderBaselinePercent,
        'rider_bonus_percent' => c.riderBonusPercent,
        'dispatcher_flat_fee' => c.dispatcherFlatFee,
        'dispatcher_shift_allowance' => c.dispatcherShiftAllowance,
        'dispatcher_percent' => c.dispatcherPercent,
        _ => 0,
      };

  Future<void> _onSave(PricingConfig original) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    setState(() => _submitting = true);

    final newConfig = PricingConfig(
      id: original.id,
      localRatePerKm:
          double.tryParse(_controllers['local_rate_per_km']!.text) ?? 0,
      localMinimumFee:
          double.tryParse(_controllers['local_minimum_fee']!.text) ?? 0,
      localRoundingIncrement:
          int.tryParse(_controllers['local_rounding_increment']!.text) ?? 0,
      regionalBaseFee:
          double.tryParse(_controllers['regional_base_fee']!.text) ?? 0,
      regionalMinimumFee:
          double.tryParse(_controllers['regional_minimum_fee']!.text) ?? 0,
      regionalRoundingIncrement:
          int.tryParse(_controllers['regional_rounding_increment']!.text) ?? 0,
      riderBaselinePercent:
          double.tryParse(_controllers['rider_baseline_percent']!.text) ?? 0,
      riderBonusPercent:
          double.tryParse(_controllers['rider_bonus_percent']!.text) ?? 0,
      dispatcherCompensationModel: _dispatcherModel,
      dispatcherFlatFee:
          double.tryParse(_controllers['dispatcher_flat_fee']!.text) ?? 0,
      dispatcherShiftAllowance:
          double.tryParse(_controllers['dispatcher_shift_allowance']!.text) ??
              0,
      dispatcherPercent:
          double.tryParse(_controllers['dispatcher_percent']!.text) ?? 0,
      rewardTier1Threshold: original.rewardTier1Threshold,
      rewardTier1DiscountPercent: original.rewardTier1DiscountPercent,
      rewardTier2Threshold: original.rewardTier2Threshold,
      rewardRollingWindowDays: original.rewardRollingWindowDays,
      updatedBy: original.updatedBy,
      createdAt: original.createdAt,
      updatedAt: original.updatedAt,
    );

    final repo = ref.read(pricingConfigRepositoryProvider);
    final result = await repo.update(newConfig);

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (_) {
        ref.invalidate(ownerPricingConfigProvider);
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(messages.pricingConfigurationSaved)),
        );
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
    final configAsync = ref.watch(ownerPricingConfigProvider);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pricingConfiguration)),
      body: configAsync.when(
        loading: () => const LoadingView(),
        error: (_, __) => ErrorView(
          message: context.l10n.couldNotLoadPricingConfig,
          onRetry: () => ref.invalidate(ownerPricingConfigProvider),
        ),
        data: (config) {
          _ensureInitialized(config);
          return SafeArea(
            child: Form(
              key: _formKey,
              autovalidateMode: _autoValidate,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenH),
                children: [
                  _section(
                    context.l10n.localDelivery,
                    context.l10n.sameDayDeliveriesWithinTheBranchSServiceArea,
                    [
                      _numField('local_rate_per_km', context.l10n.ratePerKm, 'TZS',
                          decimal: true),
                      _numField('local_minimum_fee', context.l10n.minimumFee, 'TZS'),
                      _numField('local_rounding_increment',
                          context.l10n.roundingIncrement, 'TZS',
                          integer: true,
                          hint: context.l10n.roundUpToTheNextIncrement),
                    ],
                  ),
                  _section(
                    context.l10n.regionalDelivery,
                    context.l10n.setTheOdsRegionalFeeBusCargoFareIs,
                    [
                      _numField('regional_base_fee', context.l10n.odsFeeBase, 'TZS'),
                      _numField('regional_minimum_fee', context.l10n.minimumFee, 'TZS'),
                      _numField('regional_rounding_increment',
                          context.l10n.roundingIncrement, 'TZS',
                          integer: true),
                    ],
                  ),
                  _section(
                    context.l10n.compensation,
                    context.l10n.riderEarningPercentagesAndDispatcherPayModel,
                    [
                      _numField('rider_baseline_percent', context.l10n.riderBaseline, '%',
                          decimal: true),
                      _numField('rider_bonus_percent', context.l10n.riderBonus, '%',
                          decimal: true,
                          hint: context.l10n.additionalOrderBonusOnTopOfBaseline),
                      _dispatcherModelField(),
                      if (_dispatcherModel ==
                          DispatcherCompensationModel.flatPerPackage)
                        _numField('dispatcher_flat_fee',
                            context.l10n.dispatcherFeePerPackage, 'TZS'),
                      if (_dispatcherModel ==
                          DispatcherCompensationModel.shiftAllowance)
                        _numField('dispatcher_shift_allowance',
                            context.l10n.shiftAllowance, 'TZS'),
                      if (_dispatcherModel ==
                          DispatcherCompensationModel.percentOfFee)
                        _numField(
                            'dispatcher_percent', context.l10n.dispatcherPercent, '%',
                            decimal: true),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: context.l10n.saveChanges,
                    onPressed: _submitting ? null : () => _onSave(config),
                    isLoading: _submitting,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _section(String title, String subtitle, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  children[i],
                  if (i < children.length - 1)
                    const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _numField(
    String field,
    String label,
    String? unit, {
    bool integer = false,
    bool decimal = false,
    String? hint,
  }) {
    final meta = _validatorsFor(field);
    return AppTextField(
      controller: _controllers[field]!,
      label: unit == null ? label : '$label ($unit)',
      hint: hint,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          integer && !decimal ? RegExp(r'\d') : RegExp(r'[\d.]'),
        ),
      ],
      validator: (v) {
        final text = v?.trim() ?? '';
        if (text.isEmpty) return context.l10n.isRequired(label);
        final parsed = integer ? int.tryParse(text) : double.tryParse(text);
        if (parsed == null) return context.l10n.enterAValidNumber;
        if (parsed < 0) return context.l10n.mustBeNonNegative;
        if (meta['max'] != null && parsed > meta['max']!) {
          return context.l10n.mustBeAtMost(meta['max']!);
        }
        return null;
      },
    );
  }

  Map<String, num?> _validatorsFor(String field) => switch (field) {
        'rider_baseline_percent' ||
        'rider_bonus_percent' ||
        'dispatcher_percent' =>
          {'max': 100},
        _ => {'max': null},
      };

  Widget _dispatcherModelField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.dispatcherCompensationModel,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        DropdownButtonFormField<DispatcherCompensationModel>(
          initialValue: _dispatcherModel,
          decoration: const InputDecoration(),
          items: [
            DropdownMenuItem(
              value: DispatcherCompensationModel.flatPerPackage,
              child: Text(context.l10n.fixedAmountPerPackage),
            ),
            DropdownMenuItem(
              value: DispatcherCompensationModel.shiftAllowance,
              child: Text(context.l10n.shiftAllowance),
            ),
            DropdownMenuItem(
              value: DispatcherCompensationModel.percentOfFee,
              child: Text(context.l10n.percentageOfFee),
            ),
          ],
          onChanged: _submitting
              ? null
              : (v) {
                  if (v != null) setState(() => _dispatcherModel = v);
                },
        ),
      ],
    );
  }
}
