import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/tanzania_phone_input_formatters.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../widgets/dar_es_salaam_map_picker.dart';
import '../../../../../widgets/widgets.dart';
import '../widgets/wizard_bottom_bar.dart';

/// Send step 3: recipient + destination details.
///
/// Collects the person receiving the delivery (name + phone) and where
/// they are (address + GPS).
class SendRecipientStep extends StatefulWidget {
  final void Function({
    required String recipientName,
    required String recipientPhone,
    required String destinationAddress,
    required double destinationLatitude,
    required double destinationLongitude,
  }) onSubmitted;
  final VoidCallback onBack;

  const SendRecipientStep({
    super.key,
    required this.onSubmitted,
    required this.onBack,
  });

  @override
  State<SendRecipientStep> createState() => _SendRecipientStepState();
}

class _SendRecipientStepState extends State<SendRecipientStep> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _latController = TextEditingController();
  final _lngController = TextEditingController();
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  LatLng? get _initialMapPosition {
    final latitude = double.tryParse(_latController.text);
    final longitude = double.tryParse(_lngController.text);
    if (latitude == null ||
        longitude == null ||
        (latitude == 0 && longitude == 0)) return null;
    return LatLng(latitude, longitude);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _latController.dispose();
    _lngController.dispose();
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
      destinationAddress: _addressController.text.trim(),
      destinationLatitude: double.parse(_latController.text.trim()),
      destinationLongitude: double.parse(_lngController.text.trim()),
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
                  context.l10n.theRiderWillContactThisPersonAndDeliverTo,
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
                  context.l10n.deliveryAddress,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppTextField(
                  controller: _addressController,
                  label: context.l10n.address,
                  hint: context.l10n.streetAreaCity,
                  prefixIcon: Icons.location_on_outlined,
                  maxLines: 2,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.isEmpty) return context.l10n.addressIsRequired;
                    if (s.length < 5) return context.l10n.addressIsTooShort;
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                DarEsSalaamMapPicker(
                  initialPosition: _initialMapPosition,
                  enabled: true,
                  onChanged: (point) {
                    _latController.text = point.latitude.toString();
                    _lngController.text = point.longitude.toString();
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
