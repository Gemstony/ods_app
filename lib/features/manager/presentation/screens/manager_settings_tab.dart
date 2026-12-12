import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/branch.dart';
import '../../../../data/models/manager_delivery_pricing.dart';
import '../../../../data/models/setting.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/widgets/payment_methods_card.dart';
import '../providers/manager_branch_providers.dart';
import '../providers/manager_settings_providers.dart';
import 'manager_profile_tab.dart';
import 'manager_staff_tab.dart';
import 'staff_form_screen.dart';

class ManagerSettingsTab extends ConsumerWidget {
  const ManagerSettingsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(managerBranchProvider);
    final settings = ref.watch(managerOperationalSettingsProvider);
    final pricing = ref.watch(managerDeliveryPricingProvider);

    if (branch.isLoading || settings.isLoading || pricing.isLoading) {
      return LoadingView(message: context.l10n.loadingManagerSettings);
    }

    if (branch.hasError || settings.hasError || pricing.hasError) {
      return ErrorView(
        message: context.l10n.couldNotLoadManagerSettings,
        onRetry: () {
          ref.invalidate(managerBranchProvider);
          ref.invalidate(managerOperationalSettingsProvider);
          ref.invalidate(managerDeliveryPricingProvider);
        },
      );
    }

    return _ManagerSettingsContent(
      branch: branch.requireValue,
      settings: settings.requireValue,
      pricing: pricing.requireValue,
    );
  }
}

class _ManagerSettingsContent extends ConsumerStatefulWidget {
  final Branch branch;
  final Map<String, List<Setting>> settings;
  final ManagerDeliveryPricing pricing;

  const _ManagerSettingsContent({
    required this.branch,
    required this.settings,
    required this.pricing,
  });

  @override
  ConsumerState<_ManagerSettingsContent> createState() =>
      _ManagerSettingsContentState();
}

class _ManagerSettingsContentState
    extends ConsumerState<_ManagerSettingsContent> {
  static List<(String, String)> get _days => [
    ('monday', messages.monday),
    ('tuesday', messages.tuesday),
    ('wednesday', messages.wednesday),
    ('thursday', messages.thursday),
    ('friday', messages.friday),
    ('saturday', messages.saturday),
    ('sunday', messages.sunday),
  ];

  static List<_NumericFieldSpec> get _operationalFields => [
    _NumericFieldSpec(
      keyName: 'batching.window_minutes',
      label: messages.batchingWindow,
      unit: messages.minutes,
      min: 1,
      max: 120,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'batching.early_closure_minutes',
      label: messages.earlyClosure,
      unit: messages.minutes,
      min: 0,
      max: 60,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'batching.max_batch_size',
      label: messages.maximumBatchSize,
      min: 1,
      max: 100,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'location.pickup_radius_km',
      label: messages.pickupRadius,
      unit: messages.km,
      min: 0,
      max: 500,
      integer: false,
    ),
    _NumericFieldSpec(
      keyName: 'location.location_freshness_minutes',
      label: messages.locationFreshness,
      unit: messages.minutes,
      min: 0,
      max: 120,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'location.assignment_timeout_minutes',
      label: messages.assignmentTimeout,
      unit: messages.minutes,
      min: 1,
      max: 60,
      integer: true,
    ),
  ];

  late Branch _branch;
  late Map<String, Map<String, dynamic>> _officeHours;
  late Map<String, dynamic> _settingValues;
  late bool _batchingEnabled;
  final Map<String, TextEditingController> _operationalControllers = {};
  final Map<String, TextEditingController> _pricingControllers = {};

  bool _officeHoursDirty = false;
  bool _savingOfficeHours = false;
  bool _savingOperational = false;
  bool _savingPricing = false;

  @override
  void initState() {
    super.initState();
    _branch = widget.branch;
    _officeHours = _normalizeOfficeHours(widget.branch.operatingHours);
    _settingValues = _valuesByKey(widget.settings);
    _batchingEnabled = _settingValues['batching.enabled'] == true;

    for (final spec in _operationalFields) {
      _operationalControllers[spec.keyName] = TextEditingController(
        text: _settingValues[spec.keyName]?.toString() ?? '',
      );
    }

    final pricing = widget.pricing;
    _pricingControllers.addAll({
      'local_rate_per_km':
          TextEditingController(text: _displayNumber(pricing.localRatePerKm)),
      'local_minimum_fee':
          TextEditingController(text: _displayNumber(pricing.localMinimumFee)),
      'local_rounding_increment': TextEditingController(
        text: pricing.localRoundingIncrement.toString(),
      ),
      'regional_base_fee':
          TextEditingController(text: _displayNumber(pricing.regionalBaseFee)),
      'regional_minimum_fee': TextEditingController(
        text: _displayNumber(pricing.regionalMinimumFee),
      ),
      'regional_rounding_increment': TextEditingController(
        text: pricing.regionalRoundingIncrement.toString(),
      ),
    });
  }

  @override
  void dispose() {
    for (final controller in _operationalControllers.values) {
      controller.dispose();
    }
    for (final controller in _pricingControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  static String _displayNumber(num value) =>
      value == value.toInt() ? value.toInt().toString() : value.toString();

  static Map<String, dynamic> _valuesByKey(
    Map<String, List<Setting>> groupedSettings,
  ) {
    return {
      for (final setting in groupedSettings.values.expand((items) => items))
        setting.key: setting.value,
    };
  }

  static Map<String, Map<String, dynamic>> _normalizeOfficeHours(
    Map<String, dynamic>? existing,
  ) {
    return {
      for (final (day, _) in _days) day: _normalizeDay(existing?[day]),
    };
  }

  static Map<String, dynamic> _normalizeDay(dynamic value) {
    final values = value is Map ? value : const <String, dynamic>{};
    final openValue = values['open'];
    final closeValue = values['close'];
    final validTimes = openValue is String &&
        closeValue is String &&
        RegExp(r'^(?:[01]\d|2[0-3]):[0-5]\d$').hasMatch(openValue) &&
        RegExp(r'^(?:[01]\d|2[0-3]):[0-5]\d$').hasMatch(closeValue);
    final open = validTimes ? openValue : '09:00';
    final close = validTimes ? closeValue : '17:00';
    final active = validTimes &&
        (values['active'] is bool ? values['active'] as bool : true);

    return {'active': active, 'open': open, 'close': close};
  }

  Future<void> _refresh() async {
    ref.invalidate(managerBranchProvider);
    ref.invalidate(managerOperationalSettingsProvider);
    ref.invalidate(managerDeliveryPricingProvider);
    ref.invalidate(managerPaymentMethodsProvider);
    await ref.read(managerBranchProvider.future);
    await ref.read(managerOperationalSettingsProvider.future);
    await ref.read(managerDeliveryPricingProvider.future);
  }

  Future<void> _saveOfficeHours() async {
    for (final (day, label) in _days) {
      final hours = _officeHours[day]!;
      if (hours['active'] == true &&
          _minutes(hours['open'] as String) >=
              _minutes(hours['close'] as String)) {
        _showMessage(messages.closingTimeMustBeLaterThanOpeningTime(label));
        return;
      }
    }

    setState(() => _savingOfficeHours = true);
    final result = await ref.read(branchRepositoryProvider).updateMyBranch(
          name: _branch.name,
          address: _branch.address,
          latitude: _branch.latitude,
          longitude: _branch.longitude,
          operatingHours: _officeHours,
        );

    if (!mounted) return;
    setState(() => _savingOfficeHours = false);
    result.fold(
      onSuccess: (updatedBranch) {
        setState(() {
          _branch = updatedBranch;
          _officeHours = _normalizeOfficeHours(updatedBranch.operatingHours);
          _officeHoursDirty = false;
        });
        ref.invalidate(managerBranchProvider);
        _showMessage(messages.officeHoursSaved);
      },
      onFailure: (failure) => _showFailure(failure),
    );
  }

  Future<void> _saveOperationalSettings({required bool batching}) async {
    final fields = _operationalFields.where(
      (spec) => spec.keyName.startsWith(batching ? 'batching.' : 'location.'),
    );
    final updates = <MapEntry<String, dynamic>>[];
    if (batching) {
      updates.add(MapEntry('batching.enabled', _batchingEnabled));
    }

    for (final spec in fields) {
      final text = _operationalControllers[spec.keyName]!.text.trim();
      final value = spec.integer ? int.tryParse(text) : double.tryParse(text);
      if (value == null || value < spec.min || value > spec.max) {
        _showMessage(
          messages.mustBeBetweenAnd(spec.label, spec.min, spec.max),
        );
        return;
      }
      updates.add(MapEntry(spec.keyName, value));
    }

    setState(() => _savingOperational = true);
    final result = await ref
        .read(managerSettingsRepositoryProvider)
        .updateOperationalSettings(updates);

    if (!mounted) return;
    setState(() => _savingOperational = false);
    result.fold(
      onSuccess: (_) {
        ref.invalidate(managerOperationalSettingsProvider);
        _showMessage(messages.batchingAndLocationSettingsSaved);
      },
      onFailure: (failure) => _showFailure(failure),
    );
  }

  Future<void> _savePricing() async {
    final rate =
        double.tryParse(_pricingControllers['local_rate_per_km']!.text);
    final localMinimum =
        double.tryParse(_pricingControllers['local_minimum_fee']!.text);
    final localRounding =
        int.tryParse(_pricingControllers['local_rounding_increment']!.text);
    final regionalBase =
        double.tryParse(_pricingControllers['regional_base_fee']!.text);
    final regionalMinimum =
        double.tryParse(_pricingControllers['regional_minimum_fee']!.text);
    final regionalRounding =
        int.tryParse(_pricingControllers['regional_rounding_increment']!.text);

    if (rate == null || rate < 0 || rate > 100000) {
      _showMessage(messages.localRateMustBeBetween0And100000);
      return;
    }
    if (localMinimum == null || localMinimum < 0 || localMinimum > 1000000) {
      _showMessage(messages.localMinimumFeeMustBeBetween0And1);
      return;
    }
    if (localRounding == null || localRounding < 1 || localRounding > 10000) {
      _showMessage(messages.localRoundingIncrementMustBeBetween1And10);
      return;
    }
    if (regionalBase == null || regionalBase < 0 || regionalBase > 1000000) {
      _showMessage(messages.odsBaseFeeMustBeBetween0And1);
      return;
    }
    if (regionalMinimum == null ||
        regionalMinimum < 0 ||
        regionalMinimum > 1000000) {
      _showMessage(
        messages.regionalMinimumFeeMustBeBetween0And1,
      );
      return;
    }
    if (regionalRounding == null ||
        regionalRounding < 1 ||
        regionalRounding > 10000) {
      _showMessage(
        messages.regionalRoundingIncrementMustBeBetween1And10,
      );
      return;
    }

    setState(() => _savingPricing = true);
    final result = await ref
        .read(managerSettingsRepositoryProvider)
        .updateDeliveryPricing(ManagerDeliveryPricing(
          localRatePerKm: rate,
          localMinimumFee: localMinimum,
          localRoundingIncrement: localRounding,
          regionalBaseFee: regionalBase,
          regionalMinimumFee: regionalMinimum,
          regionalRoundingIncrement: regionalRounding,
        ));

    if (!mounted) return;
    setState(() => _savingPricing = false);
    result.fold(
      onSuccess: (_) {
        ref.invalidate(managerDeliveryPricingProvider);
        _showMessage(messages.localAndRegionalDeliveryPricingSaved);
      },
      onFailure: (failure) => _showFailure(failure),
    );
  }

  int _minutes(String value) {
    final parts = value.split(':');
    return int.parse(parts[0]) * 60 + int.parse(parts[1]);
  }

  Future<void> _pickTime(String day, String field) async {
    final current = _officeHours[day]![field] as String;
    final pieces = current.split(':');
    final selected = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.tryParse(pieces.first) ?? 9,
        minute: int.tryParse(pieces.last) ?? 0,
      ),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (selected == null || !mounted) return;

    setState(() {
      _officeHours[day]![field] = '${selected.hour.toString().padLeft(2, '0')}:'
          '${selected.minute.toString().padLeft(2, '0')}';
      _officeHoursDirty = true;
    });
  }

  void _openStaff() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(context.l10n.staff)),
          body: const ManagerStaffTab(),
          floatingActionButton: FloatingActionButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StaffFormScreen()),
            ),
            tooltip: context.l10n.addStaff,
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  void _openProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(context.l10n.branchProfile)),
          body: const ManagerProfileTab(),
        ),
      ),
    );
  }

  void _showFailure(Failure failure) =>
      _showMessage(failure.message, error: true);

  void _showMessage(String message, {bool error = false}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.error : null,
      ));
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenH),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Text(
            context.l10n.settings,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            context.l10n.manageBranchHoursDeliveryOperationsAndPricing,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          _accessCards(),
          const SizedBox(height: AppSpacing.lg),
          _officeHoursCard(),
          const SizedBox(height: AppSpacing.lg),
          _batchingCard(),
          const SizedBox(height: AppSpacing.lg),
          _locationCard(),
          const SizedBox(height: AppSpacing.lg),
          _pricingCard(),
          const SizedBox(height: AppSpacing.lg),
          PaymentMethodsCard(
            methodsProvider: managerPaymentMethodsProvider,
            repositoryProvider: managerPaymentMethodRepositoryProvider,
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }

  Widget _accessCards() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _openStaff,
            icon: const Icon(Icons.badge_outlined),
            label: Text(context.l10n.staff),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _openProfile,
            icon: const Icon(Icons.person_outline_rounded),
            label: Text(context.l10n.profile),
          ),
        ),
      ],
    );
  }

  Widget _officeHoursCard() {
    final isConfigured = _branch.operatingHours?.isNotEmpty ?? false;
    return _SettingsCard(
      title: context.l10n.officeActiveDaysAndHours,
      description: isConfigured
          ? context.l10n.timesUseTanzaniaLocalTimeDistributorRequestsAreAccepted
          : context.l10n.timesUseTanzaniaLocalTimeRequestsRemainUnrestrictedUntil,
      icon: Icons.schedule_rounded,
      children: [
        for (final (day, label) in _days) ...[
          _dayRow(day, label),
          if (day != _days.last.$1) const Divider(height: AppSpacing.md),
        ],
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: context.l10n.saveOfficeHours,
            onPressed: _savingOfficeHours || !_officeHoursDirty
                ? null
                : _saveOfficeHours,
            isLoading: _savingOfficeHours,
            size: AppButtonSize.small,
          ),
        ),
      ],
    );
  }

  Widget _dayRow(String day, String label) {
    final hours = _officeHours[day]!;
    final active = hours['active'] == true;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            Switch(
              value: active,
              onChanged: (value) => setState(() {
                hours['active'] = value;
                _officeHoursDirty = true;
              }),
            ),
          ],
        ),
        if (active)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _pickTime(day, 'open'),
                    child: Text(context.l10n.opens(hours['open'])),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  child: Text(context.l10n.to),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _pickTime(day, 'close'),
                    child: Text(context.l10n.closes(hours['close'])),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _batchingCard() {
    return _SettingsCard(
      title: context.l10n.batching,
      description: context.l10n.sharedBatchingConfigurationForAllBranches,
      icon: Icons.inventory_2_outlined,
      children: [
        Material(
          color: AppColors.surface,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.batchingEnabled),
            value: _batchingEnabled,
            onChanged: (value) => setState(() => _batchingEnabled = value),
          ),
        ),
        for (final spec in _operationalFields.where(
          (field) => field.keyName.startsWith('batching.'),
        ))
          _numberField(
            controller: _operationalControllers[spec.keyName]!,
            label: spec.label,
            unit: spec.unit,
            integer: spec.integer,
          ),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: context.l10n.saveBatching,
            onPressed: _savingOperational
                ? null
                : () => _saveOperationalSettings(batching: true),
            isLoading: _savingOperational,
            size: AppButtonSize.small,
          ),
        ),
      ],
    );
  }

  Widget _locationCard() {
    return _SettingsCard(
      title: context.l10n.location,
      description: context.l10n.sharedRiderMatchingAndLocationFreshnessSettings,
      icon: Icons.location_on_outlined,
      children: [
        for (final spec in _operationalFields.where(
          (field) => field.keyName.startsWith('location.'),
        ))
          _numberField(
            controller: _operationalControllers[spec.keyName]!,
            label: spec.label,
            unit: spec.unit,
            integer: spec.integer,
          ),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: context.l10n.saveLocation,
            onPressed: _savingOperational
                ? null
                : () => _saveOperationalSettings(batching: false),
            isLoading: _savingOperational,
            size: AppButtonSize.small,
          ),
        ),
      ],
    );
  }

  Widget _pricingCard() {
    return _SettingsCard(
      title: context.l10n.deliveryPricing,
      description: context.l10n.sharedRatesForAllNewLocalAndRegionalDeliveries,
      icon: Icons.payments_outlined,
      children: [
        Text(
          context.l10n.localDelivery,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _numberField(
          controller: _pricingControllers['local_rate_per_km']!,
          label: context.l10n.ratePerKm,
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['local_minimum_fee']!,
          label: context.l10n.minimumFee,
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['local_rounding_increment']!,
          label: context.l10n.roundingIncrement,
          unit: 'TZS',
          integer: true,
        ),
        const Divider(height: AppSpacing.lg),
        Text(
          context.l10n.regionalDelivery,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          context.l10n.regionalPricingExplanation,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _numberField(
          controller: _pricingControllers['regional_base_fee']!,
          label: context.l10n.odsFeeBase,
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['regional_minimum_fee']!,
          label: context.l10n.minimumFee,
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['regional_rounding_increment']!,
          label: context.l10n.roundingIncrement,
          unit: 'TZS',
          integer: true,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: context.l10n.saveDeliveryPricing,
            onPressed: _savingPricing ? null : _savePricing,
            isLoading: _savingPricing,
            size: AppButtonSize.small,
          ),
        ),
      ],
    );
  }

  Widget _numberField({
    required TextEditingController controller,
    required String label,
    required bool integer,
    String? unit,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(decimal: !integer),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            integer ? RegExp(r'[0-9]') : RegExp(r'[0-9.]'),
          ),
        ],
        decoration: InputDecoration(
          labelText: label,
          suffixText: unit,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final List<Widget> children;

  const _SettingsCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...children,
        ],
      ),
    );
  }
}

class _NumericFieldSpec {
  final String keyName;
  final String label;
  final String? unit;
  final num min;
  final num max;
  final bool integer;

  const _NumericFieldSpec({
    required this.keyName,
    required this.label,
    required this.min,
    required this.max,
    required this.integer,
    this.unit,
  });
}
