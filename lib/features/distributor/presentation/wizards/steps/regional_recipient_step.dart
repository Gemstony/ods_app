import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/tanzania_phone_input_formatters.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../widgets/widgets.dart';
import '../widgets/wizard_bottom_bar.dart';

/// Regional step 3: recipient + destination region/district/bus stop.
///
/// Unlike Send, Regional doesn't collect GPS — the bus/cargo provider
/// handles delivery to a collection point. Instead, we collect the
/// recipient's name/phone plus the destination region, district, and
/// bus stop where the recipient picks up the package.
class RegionalRecipientStep extends StatefulWidget {
  final void Function({
    required String recipientName,
    required String recipientPhone,
    required String destinationRegion,
    required String destinationDistrict,
    required String destinationBusStop,
  }) onSubmitted;
  final VoidCallback onBack;

  const RegionalRecipientStep({
    super.key,
    required this.onSubmitted,
    required this.onBack,
  });

  @override
  State<RegionalRecipientStep> createState() => _RegionalRecipientStepState();
}

class _RegionalRecipientStepState extends State<RegionalRecipientStep> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _regionController = TextEditingController();
  final _districtController = TextEditingController();
  final _busStopController = TextEditingController();
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _regionController.dispose();
    _districtController.dispose();
    _busStopController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    widget.onSubmitted(
      recipientName: _nameController.text.trim(),
      recipientPhone: _phoneController.text.trim(),
      destinationRegion: _regionController.text.trim(),
      destinationDistrict: _districtController.text.trim(),
      destinationBusStop: _busStopController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: _autoValidate,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenH),
              children: [
                Text(
                  context.l10n.whoIsReceivingTheProducts,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  context.l10n.theRecipientWillCollectThePackageFromTheBus,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  controller: _nameController,
                  label: context.l10n.recipientName,
                  hint: context.l10n.fullName,
                  prefixIcon: Icons.person_outline,
                  textInputAction: TextInputAction.next,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.isEmpty) return context.l10n.recipientNameIsRequired;
                    if (s.length < 2) return context.l10n.nameIsTooShort;
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _phoneController,
                  label: context.l10n.recipientPhone,
                  hint: context.l10n.phoneNumberExample,
                  keyboardType: TextInputType.phone,
                  inputFormatters: tanzaniaPhoneInputFormatters,
                  prefixIcon: Icons.phone_outlined,
                  textInputAction: TextInputAction.next,
                  validator: (v) => Validators.phone(v),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  context.l10n.destination,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppTextField(
                  controller: _regionController,
                  label: context.l10n.region,
                  hint: context.l10n.eGArusha,
                  prefixIcon: Icons.map_outlined,
                  textInputAction: TextInputAction.next,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    return s.isEmpty ? context.l10n.regionIsRequired : null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _districtController,
                  label: context.l10n.district,
                  hint: context.l10n.eGArushaCity,
                  prefixIcon: Icons.location_city_outlined,
                  textInputAction: TextInputAction.next,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    return s.isEmpty ? context.l10n.districtIsRequired : null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _busStopController,
                  label: context.l10n.busStopCollectionPoint,
                  hint: context.l10n.eGNairobiRoadStation,
                  prefixIcon: Icons.directions_bus_outlined,
                  textInputAction: TextInputAction.done,
                  helperText: context.l10n.whereTheRecipientWillCollectThePackage,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    return s.isEmpty
                        ? context.l10n.busStopCollectionPointIsRequired
                        : null;
                  },
                ),
              ],
            ),
          ),
          WizardBottomBar(
            onBack: widget.onBack,
            nextLabel: context.l10n.next,
            onNext: _submit,
          ),
        ],
      ),
    );
  }
}
