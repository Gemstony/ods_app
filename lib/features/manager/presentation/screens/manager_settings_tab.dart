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
      return const LoadingView(message: 'Loading manager settings…');
    }

    if (branch.hasError || settings.hasError || pricing.hasError) {
      return ErrorView(
        message: 'Could not load manager settings.',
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
  static const _days = [
    ('monday', 'Monday'),
    ('tuesday', 'Tuesday'),
    ('wednesday', 'Wednesday'),
    ('thursday', 'Thursday'),
    ('friday', 'Friday'),
    ('saturday', 'Saturday'),
    ('sunday', 'Sunday'),
  ];

  static const _operationalFields = [
    _NumericFieldSpec(
      keyName: 'batching.window_minutes',
      label: 'Batching window',
      unit: 'minutes',
      min: 1,
      max: 120,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'batching.early_closure_minutes',
      label: 'Early closure',
      unit: 'minutes',
      min: 0,
      max: 60,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'batching.max_batch_size',
      label: 'Maximum batch size',
      min: 1,
      max: 100,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'location.pickup_radius_km',
      label: 'Pickup radius',
      unit: 'km',
      min: 0,
      max: 500,
      integer: false,
    ),
    _NumericFieldSpec(
      keyName: 'location.location_freshness_minutes',
      label: 'Location freshness',
      unit: 'minutes',
      min: 0,
      max: 120,
      integer: true,
    ),
    _NumericFieldSpec(
      keyName: 'location.assignment_timeout_minutes',
      label: 'Assignment timeout',
      unit: 'minutes',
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
        _showMessage('$label closing time must be later than opening time.');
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
        _showMessage('Office hours saved.');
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
          '${spec.label} must be between ${spec.min} and ${spec.max}.',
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
        _showMessage('Batching and location settings saved.');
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
      _showMessage('Local rate must be between 0 and 100,000 TZS.');
      return;
    }
    if (localMinimum == null || localMinimum < 0 || localMinimum > 1000000) {
      _showMessage('Local minimum fee must be between 0 and 1,000,000 TZS.');
      return;
    }
    if (localRounding == null || localRounding < 1 || localRounding > 10000) {
      _showMessage('Local rounding increment must be between 1 and 10,000.');
      return;
    }
    if (regionalBase == null || regionalBase < 0 || regionalBase > 1000000) {
      _showMessage('ODS base fee must be between 0 and 1,000,000 TZS.');
      return;
    }
    if (regionalMinimum == null ||
        regionalMinimum < 0 ||
        regionalMinimum > 1000000) {
      _showMessage(
        'Regional minimum fee must be between 0 and 1,000,000 TZS.',
      );
      return;
    }
    if (regionalRounding == null ||
        regionalRounding < 1 ||
        regionalRounding > 10000) {
      _showMessage(
        'Regional rounding increment must be between 1 and 10,000.',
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
        _showMessage('Local and regional delivery pricing saved.');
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
          appBar: AppBar(title: const Text('Staff')),
          body: const ManagerStaffTab(),
          floatingActionButton: FloatingActionButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StaffFormScreen()),
            ),
            tooltip: 'Add staff',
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
          appBar: AppBar(title: const Text('Branch profile')),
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
            'Settings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Manage branch hours, delivery operations, and pricing.',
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
            label: const Text('Staff'),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _openProfile,
            icon: const Icon(Icons.person_outline_rounded),
            label: const Text('Profile'),
          ),
        ),
      ],
    );
  }

  Widget _officeHoursCard() {
    final isConfigured = _branch.operatingHours?.isNotEmpty ?? false;
    return _SettingsCard(
      title: 'Office active days and hours',
      description: isConfigured
          ? 'Times use Tanzania local time. Distributor requests are accepted only during these hours.'
          : 'Times use Tanzania local time. Requests remain unrestricted until you save an office schedule.',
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
            label: 'Save office hours',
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
                    child: Text('Opens ${hours['open']}'),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  child: Text('to'),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _pickTime(day, 'close'),
                    child: Text('Closes ${hours['close']}'),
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
      title: 'Batching',
      description: 'Shared batching configuration for all branches.',
      icon: Icons.inventory_2_outlined,
      children: [
        Material(
          color: AppColors.surface,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Batching enabled'),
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
            label: 'Save batching',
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
      title: 'Location',
      description: 'Shared rider-matching and location-freshness settings.',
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
            label: 'Save location',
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
      title: 'Delivery pricing',
      description: 'Shared rates for all new local and regional deliveries.',
      icon: Icons.payments_outlined,
      children: [
        Text(
          'Local delivery',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _numberField(
          controller: _pricingControllers['local_rate_per_km']!,
          label: 'Rate per km',
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['local_minimum_fee']!,
          label: 'Minimum fee',
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['local_rounding_increment']!,
          label: 'Rounding increment',
          unit: 'TZS',
          integer: true,
        ),
        const Divider(height: AppSpacing.lg),
        Text(
          'Regional delivery',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'The ODS fee defaults to TZS 2,000. The minimum and rounding '
          'settings below affect the final amount. Bus/cargo transport is '
          'paid separately to the provider outside the app.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _numberField(
          controller: _pricingControllers['regional_base_fee']!,
          label: 'ODS fee base',
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['regional_minimum_fee']!,
          label: 'Minimum fee',
          unit: 'TZS',
          integer: false,
        ),
        _numberField(
          controller: _pricingControllers['regional_rounding_increment']!,
          label: 'Rounding increment',
          unit: 'TZS',
          integer: true,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: 'Save delivery pricing',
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
