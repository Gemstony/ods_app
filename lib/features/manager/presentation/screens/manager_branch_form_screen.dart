import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/branch.dart';
import '../../../../shared/providers/branch_providers.dart';
import '../../../../shared/providers/dashboard_providers.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/dar_es_salaam_map_picker.dart';
import '../../../../widgets/widgets.dart';
import '../providers/manager_branch_providers.dart';
import '../providers/manager_dashboard_providers.dart';

/// Manager-specific edit form for their own branch.
///
/// Only name, address, latitude, and longitude are editable. Code and
/// status are intentionally omitted — those are Owner-only (see 6.1's
/// `UpdateBranchRequest`). Operating hours are preserved from the
/// initial branch — no hours editor yet (deferred to a polish pass).
class ManagerBranchFormScreen extends ConsumerStatefulWidget {
  final Branch initialBranch;
  const ManagerBranchFormScreen({super.key, required this.initialBranch});

  @override
  ConsumerState<ManagerBranchFormScreen> createState() =>
      _ManagerBranchFormScreenState();
}

class _ManagerBranchFormScreenState
    extends ConsumerState<ManagerBranchFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _latController;
  late final TextEditingController _lngController;

  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  final Map<String, String?> _serverErrors = {};

  @override
  void initState() {
    super.initState();
    final b = widget.initialBranch;
    _nameController = TextEditingController(text: b.name);
    _addressController = TextEditingController(text: b.address);
    _latController = TextEditingController(text: b.latitude.toString());
    _lngController = TextEditingController(text: b.longitude.toString());
  }

  LatLng? get _initialMapPosition {
    final latitude = double.tryParse(_latController.text);
    final longitude = double.tryParse(_lngController.text);
    if (latitude == null || longitude == null || (latitude == 0 && longitude == 0)) return null;
    return LatLng(latitude, longitude);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _latController.dispose();
    _lngController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    setState(() => _serverErrors.clear());

    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    setState(() => _submitting = true);

    final repo = ref.read(branchRepositoryProvider);
    final result = await repo.updateMyBranch(
      name: _nameController.text.trim(),
      address: _addressController.text.trim(),
      latitude: double.tryParse(_latController.text.trim()) ?? 0,
      longitude: double.tryParse(_lngController.text.trim()) ?? 0,
      operatingHours: widget.initialBranch.operatingHours,
    );

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (_) {
        // Invalidate all three caches that hold branch data:
        //   - managerBranchProvider (used by Profile tab)
        //   - currentBranchProvider (used by staff form banner)
        //   - managerDashboardProvider (Home tab shows branch name)
        ref.invalidate(managerBranchProvider);
        ref.invalidate(currentBranchProvider);
        ref.invalidate(managerDashboardProvider);
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(messages.branchUpdated)),
        );
      },
      onFailure: (failure) => _handleFailure(failure),
    );
  }

  void _handleFailure(Failure failure) {
    if (failure.fieldErrors.isNotEmpty) {
      setState(() {
        for (final e in failure.fieldErrors.entries) {
          _serverErrors[e.key] = e.value.isEmpty ? null : e.value.first;
        }
        _autoValidate = AutovalidateMode.onUserInteraction;
      });
      _formKey.currentState?.validate();
    } else {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(
          content: Text(failure.message),
          backgroundColor: AppColors.error,
        ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.editBranch)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenH),
            children: [
              // ─── Locked fields ─────────────────────────────
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _lockedField(context, context.l10n.code, widget.initialBranch.code),
                    const SizedBox(height: AppSpacing.xxs),
                    _lockedField(
                      context,
                      context.l10n.status,
                      widget.initialBranch.isActive ? context.l10n.active : context.l10n.inactive,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // ─── Editable fields ────────────────────────────
              AppTextField(
                controller: _nameController,
                label: context.l10n.branchName,
                prefixIcon: Icons.store_outlined,
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    _serverErrors['name'] ?? _required(v, context.l10n.branchName),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _addressController,
                label: context.l10n.address,
                prefixIcon: Icons.location_on_outlined,
                enabled: !_submitting,
                maxLines: 2,
                validator: (v) =>
                    _serverErrors['address'] ?? _required(v, context.l10n.address),
              ),
              const SizedBox(height: AppSpacing.sm),
              DarEsSalaamMapPicker(
                initialPosition: _initialMapPosition,
                errorText: _serverErrors['latitude'] ?? _serverErrors['longitude'],
                enabled: !_submitting,
                onChanged: (point) {
                  _latController.text = point.latitude.toString();
                  _lngController.text = point.longitude.toString();
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: context.l10n.saveChanges,
                onPressed: _onSubmit,
                isLoading: _submitting,
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _lockedField(BuildContext context, String label, String value) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        SizedBox(
          width: 60,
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
            style: text.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ),
        Text(
          context.l10n.locked,
          style: text.bodySmall?.copyWith(
            color: AppColors.onSurfaceSubtle,
            fontStyle: FontStyle.italic,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? context.l10n.isRequired(label) : null;

  String? _validateLat(String? v) {
    final d = double.tryParse(v?.trim() ?? '');
    if (d == null) return context.l10n.latitudeIsRequired;
    if (d < -90 || d > 90) return context.l10n.mustBeBetween90And90;
    return null;
  }

  String? _validateLng(String? v) {
    final d = double.tryParse(v?.trim() ?? '');
    if (d == null) return context.l10n.longitudeIsRequired;
    if (d < -180 || d > 180) return context.l10n.mustBeBetween180And180;
    return null;
  }
}
