import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ods_app/features/owner/presentation/providers/owner_branch_providers.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/tanzania_phone_input_formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/models/auth/auth_user.dart';
import '../../../../data/models/create_user_input.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../providers/owner_user_providers.dart';
import '../../../../shared/providers/dashboard_providers.dart';

/// Create a new user or edit an existing user's profile.
///
/// Role-conditional field display:
///   Manager  → branch picker on create only
///   Receiver → branch picker + dispatcher toggle
///   Rider    → branch picker + NIDA + sex + DOB + vehicle fields
///
/// Distributors are NOT created here — they self-register and are
/// approved from the detail screen. Owners cannot be created (singleton).
class UserFormScreen extends ConsumerStatefulWidget {
  final AuthUser? initialUser;
  const UserFormScreen({super.key, this.initialUser});

  @override
  ConsumerState<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends ConsumerState<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmController = TextEditingController();

  // Rider-only
  final _nidaController = TextEditingController();
  final _dobController = TextEditingController();
  final _vehicleTypeController = TextEditingController();
  final _vehicleColorController = TextEditingController();
  final _plateController = TextEditingController();

  String _role = 'manager';
  int? _branchId;
  bool _dispatcherEnabled = false;
  String _sex = 'male';
  String _vehicleOwnership = 'owned';

  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  final Map<String, String?> _serverErrors = {};

  bool get _isEdit => widget.initialUser != null;

  @override
  void initState() {
    super.initState();
    final user = widget.initialUser;
    if (user == null) return;
    _role = user.role;
    _branchId = user.branch?.id ?? user.branchId;
    _nameController.text = user.name;
    _emailController.text = user.email;
    _phoneController.text = user.phone;
    _dispatcherEnabled = user.dispatcherEnabled;
    _nidaController.text = user.nida ?? '';
    _sex = user.sex ?? 'male';
    _dobController.text =
        user.dateOfBirth?.toIso8601String().split('T').first ?? '';
    _vehicleTypeController.text = user.vehicleType ?? '';
    _vehicleColorController.text = user.vehicleColor ?? '';
    _vehicleOwnership = user.vehicleOwnership ?? 'owned';
    _plateController.text = user.plateNumber ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    _nidaController.dispose();
    _dobController.dispose();
    _vehicleTypeController.dispose();
    _vehicleColorController.dispose();
    _plateController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    setState(() => _serverErrors.clear());

    if ((!_isEdit || _role == 'receiver' || _role == 'rider') &&
        _branchId == null) {
      _showSnack(messages.pleaseSelectABranch, isError: true);
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    setState(() => _submitting = true);

    final repo = ref.read(userRepositoryProvider);
    if (_isEdit) {
      final result = await repo.update(
        widget.initialUser!.id,
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        branchId: _role == 'receiver' || _role == 'rider' ? _branchId : null,
        dispatcherEnabled: _role == 'receiver' ? _dispatcherEnabled : null,
        nida: _role == 'rider' ? _nidaController.text.trim() : null,
        sex: _role == 'rider' ? _sex : null,
        dateOfBirth: _role == 'rider' ? _dobController.text.trim() : null,
        vehicleType:
            _role == 'rider' ? _vehicleTypeController.text.trim() : null,
        vehicleColor:
            _role == 'rider' ? _vehicleColorController.text.trim() : null,
        vehicleOwnership: _role == 'rider' ? _vehicleOwnership : null,
        plateNumber: _role == 'rider' ? _plateController.text.trim() : null,
      );
      if (!mounted) return;
      setState(() => _submitting = false);
      result.fold(
        onSuccess: (_) {
          ref.invalidate(ownerUserProvider(widget.initialUser!.id));
          ref.invalidate(ownerUsersProvider);
          ref.invalidate(availableManagersProvider);
          Navigator.of(context).pop();
        },
        onFailure: _handleFailure,
      );
      return;
    }

    final input = CreateUserInput(
      role: _role,
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
      passwordConfirmation: _passwordConfirmController.text,
      branchId: _branchId!,
      dispatcherEnabled: _role == 'receiver' ? _dispatcherEnabled : null,
      nida: _role == 'rider' ? _nidaController.text.trim() : null,
      sex: _role == 'rider' ? _sex : null,
      dateOfBirth: _role == 'rider' ? _dobController.text.trim() : null,
      vehicleType: _role == 'rider' ? _vehicleTypeController.text.trim() : null,
      vehicleColor:
          _role == 'rider' ? _vehicleColorController.text.trim() : null,
      vehicleOwnership: _role == 'rider' ? _vehicleOwnership : null,
      plateNumber: _role == 'rider' ? _plateController.text.trim() : null,
    );

    final result = await repo.create(input);

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (user) {
        // Refresh the users list, the branch-manager picker (so a new
        // Manager appears immediately in 5.5's assign-manager sheet),
        // and the dashboard KPIs (which count users by role).
        ref.invalidate(ownerUsersProvider);
        ref.invalidate(availableManagersProvider);
        ref.invalidate(ownerDashboardProvider);

        Navigator.of(context).pop();
        _showSnack(messages.userCreated(_roleLabel(_role), user.name));
      },
      onFailure: _handleFailure,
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
      _showSnack(failure.message, isError: true);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : null,
      ));
  }

  @override
  Widget build(BuildContext context) {
    final branchesAsync = ref.watch(ownerBranchesProvider);

    return Scaffold(
      appBar: AppBar(
          title:
              Text(_isEdit ? context.l10n.editProfile : context.l10n.addUser)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenH),
            children: [
              // ─── Role selector ──────────────────────────────
              if (!_isEdit) ...[
                Text(
                  context.l10n.role,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                        value: 'manager', label: Text(context.l10n.manager)),
                    ButtonSegment(
                        value: 'receiver', label: Text(context.l10n.receiver)),
                    ButtonSegment(
                        value: 'rider', label: Text(context.l10n.rider)),
                  ],
                  selected: {_role},
                  onSelectionChanged: _submitting
                      ? null
                      : (s) => setState(() => _role = s.first),
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // ─── Common fields ──────────────────────────────
              AppTextField(
                controller: _nameController,
                label: context.l10n.fullName,
                prefixIcon: Icons.person_outline,
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    _serverErrors['name'] ??
                    _required(v, context.l10n.fullName),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _emailController,
                label: context.l10n.email,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.mail_outline,
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: (v) => _serverErrors['email'] ?? _validateEmail(v),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _phoneController,
                label: context.l10n.phone,
                hint: context.l10n.phoneNumberExample,
                keyboardType: TextInputType.phone,
                inputFormatters: tanzaniaPhoneInputFormatters,
                prefixIcon: Icons.phone_outlined,
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: (v) => _serverErrors['phone'] ?? _validatePhone(v),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (!_isEdit) ...[
                AppTextField(
                  controller: _passwordController,
                  label: context.l10n.password,
                  hint: context.l10n.atLeast8Characters,
                  obscureText: true,
                  prefixIcon: Icons.lock_outline,
                  enabled: !_submitting,
                  textInputAction: TextInputAction.next,
                  validator: (v) =>
                      _serverErrors['password'] ?? _validatePassword(v),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _passwordConfirmController,
                  label: context.l10n.confirmPassword,
                  obscureText: true,
                  prefixIcon: Icons.lock_outline,
                  enabled: !_submitting,
                  validator: (v) => v != _passwordController.text
                      ? context.l10n.passwordsDoNotMatch
                      : null,
                ),
              ],
              const SizedBox(height: AppSpacing.md),

              // ─── Branch picker ──────────────────────────────
              if (!_isEdit || _role == 'receiver' || _role == 'rider') ...[
                Text(
                  context.l10n.branch,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                branchesAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) => Text(
                    context.l10n.couldNotLoadBranches,
                    style: const TextStyle(color: AppColors.error),
                  ),
                  data: (branches) => DropdownButtonFormField<int>(
                    initialValue: _branchId,
                    decoration: InputDecoration(labelText: context.l10n.branch),
                    items: branches
                        .where(
                            (b) => b.isActive || (_isEdit && b.id == _branchId))
                        .map((b) => DropdownMenuItem(
                              value: b.id,
                              child: Text('${b.name} (${b.code})'),
                            ))
                        .toList(growable: false),
                    onChanged: _submitting
                        ? null
                        : (v) => setState(() => _branchId = v),
                    validator: (v) =>
                        v == null ? context.l10n.branchIsRequired : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // ─── Receiver-only ──────────────────────────────
              if (_role == 'receiver') ...[
                SwitchListTile.adaptive(
                  title: Text(context.l10n.dispatcherEnabled),
                  subtitle: Text(
                    context.l10n.allowsThisReceiverToDispatchRegionalDeliveries,
                  ),
                  value: _dispatcherEnabled,
                  onChanged: _submitting
                      ? null
                      : (v) => setState(() => _dispatcherEnabled = v),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],

              // ─── Rider-only ─────────────────────────────────
              if (_role == 'rider') ...[
                AppTextField(
                  controller: _nidaController,
                  label: context.l10n.nidaNumber,
                  hint: context.l10n.label20Digits,
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.badge_outlined,
                  enabled: !_submitting,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(20),
                  ],
                  validator: (v) => _serverErrors['nida'] ?? _validateNida(v),
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _sex,
                  decoration: InputDecoration(labelText: context.l10n.sex),
                  items: [
                    DropdownMenuItem(
                        value: 'male', child: Text(context.l10n.male)),
                    DropdownMenuItem(
                        value: 'female', child: Text(context.l10n.female)),
                    DropdownMenuItem(
                        value: 'other', child: Text(context.l10n.otherOption)),
                  ],
                  onChanged: _submitting
                      ? null
                      : (v) => setState(() => _sex = v ?? _sex),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _dobController,
                  label: context.l10n.dateOfBirth,
                  hint: context.l10n.yyyyMmDd,
                  prefixIcon: Icons.calendar_today_outlined,
                  enabled: !_submitting,
                  validator: (v) =>
                      _serverErrors['date_of_birth'] ?? _validateDate(v),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _vehicleTypeController,
                  label: context.l10n.vehicleType,
                  hint: context.l10n.motorcycleCarBicycle,
                  prefixIcon: Icons.two_wheeler_outlined,
                  enabled: !_submitting,
                  validator: (v) =>
                      _serverErrors['vehicle_type'] ??
                      _required(v, context.l10n.vehicleType),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _vehicleColorController,
                  label: context.l10n.vehicleColor,
                  hint: context.l10n.red,
                  prefixIcon: Icons.color_lens_outlined,
                  enabled: !_submitting,
                  validator: (v) =>
                      _serverErrors['vehicle_color'] ??
                      _required(v, context.l10n.vehicleColor),
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _vehicleOwnership,
                  decoration:
                      InputDecoration(labelText: context.l10n.vehicleOwnership),
                  items: [
                    DropdownMenuItem(
                        value: 'owned', child: Text(context.l10n.owned)),
                    DropdownMenuItem(
                        value: 'rented', child: Text(context.l10n.rented)),
                    DropdownMenuItem(
                        value: 'company', child: Text(context.l10n.company)),
                  ],
                  onChanged: _submitting
                      ? null
                      : (v) => setState(
                          () => _vehicleOwnership = v ?? _vehicleOwnership),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  controller: _plateController,
                  label: context.l10n.plateNumber,
                  hint: context.l10n.t123abc,
                  prefixIcon: Icons.tag_outlined,
                  enabled: !_submitting,
                  validator: (v) =>
                      _serverErrors['plate_number'] ??
                      _required(v, context.l10n.plateNumber),
                ),
              ],

              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: _isEdit
                    ? context.l10n.saveChanges
                    : context.l10n.createUser,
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

  // ─── Helpers ────────────────────────────────────────────────
  String _roleLabel(String role) => switch (role) {
        'manager' => context.l10n.manager,
        'receiver' => context.l10n.receiver,
        'rider' => context.l10n.rider,
        _ => context.l10n.user,
      };

  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? context.l10n.isRequired(label) : null;

  String? _validateEmail(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return context.l10n.emailIsRequired;
    if (!RegExp(r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$')
        .hasMatch(s)) {
      return context.l10n.enterAValidEmailAddress;
    }
    return null;
  }

  String? _validatePhone(String? v) {
    return Validators.required(v, label: context.l10n.phone) ??
        Validators.phone(v);
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return context.l10n.passwordIsRequired;
    if (v.length < 8) return context.l10n.passwordMustBeAtLeast8Characters;
    return null;
  }

  String? _validateNida(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return context.l10n.nidaNumberIsRequired;
    if (s.length != 20) return context.l10n.nidaNumberMustBeExactly20Digits;
    return null;
  }

  String? _validateDate(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return context.l10n.dateOfBirthIsRequired;
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s)) {
      return context.l10n.useTheFormatYyyyMmDd;
    }
    final parsed = DateTime.tryParse(s);
    if (parsed == null) return context.l10n.enterAValidDate;
    if (!parsed.isBefore(DateTime.now())) return context.l10n.mustBeInThePast;
    return null;
  }
}
