import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../widgets/widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    required this.email,
    super.key,
  });

  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmationController = TextEditingController();
  late final AuthRepository _authRepository;

  bool _submitting = false;
  bool _resending = false;
  bool _completed = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  final Map<String, String?> _serverErrors = {};

  @override
  void initState() {
    super.initState();
    _authRepository = AuthRepository();
  }

  @override
  void dispose() {
    _otpController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    _serverErrors.clear();
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    setState(() => _submitting = true);
    final result = await _authRepository.resetPasswordWithOtp(
      email: widget.email,
      otp: _otpController.text,
      password: _passwordController.text,
      passwordConfirmation: _confirmationController.text,
    );

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (_) => setState(() => _completed = true),
      onFailure: _handleFailure,
    );
  }

  Future<void> _resendCode() async {
    setState(() => _resending = true);
    final result = await _authRepository.requestPasswordResetOtp(
      email: widget.email,
    );

    if (!mounted) return;
    setState(() => _resending = false);

    result.fold(
      onSuccess: (_) {
        _otpController.clear();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            const SnackBar(
              content: Text(
                'If you requested a code in the last 5 minutes, use that code. '
                'Otherwise, a new code will be sent to the registered phone if '
                'this email matches an account.',
              ),
            ),
          );
      },
      onFailure: _handleFailure,
    );
  }

  void _handleFailure(Failure failure) {
    const formFields = {'otp', 'password', 'password_confirmation'};
    final visibleErrors = Map.fromEntries(
      failure.fieldErrors.entries
          .where((entry) => formFields.contains(entry.key)),
    );

    if (visibleErrors.isNotEmpty) {
      setState(() {
        for (final entry in visibleErrors.entries) {
          _serverErrors[entry.key] =
              entry.value.isEmpty ? null : entry.value.first;
        }
        _autoValidate = AutovalidateMode.onUserInteraction;
      });
      _formKey.currentState?.validate();
      return;
    }

    final fieldMessage = failure.fieldErrors.values
        .expand((messages) => messages)
        .firstWhere((message) => message.isNotEmpty,
            orElse: () => failure.message);

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(fieldMessage),
          backgroundColor: AppColors.error,
        ),
      );
  }

  String get _maskedEmail {
    final parts = widget.email.split('@');
    if (parts.length != 2 || parts.first.isEmpty) return widget.email;

    return '${parts.first[0]}***@${parts.last}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify and reset'),
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: _submitting || _resending
              ? null
              : () => context.go(RouteNames.forgotPassword),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenH),
          child: _completed ? _buildSuccess(textTheme) : _buildForm(textTheme),
        ),
      ),
    );
  }

  Widget _buildForm(TextTheme textTheme) {
    return Form(
      key: _formKey,
      autovalidateMode: _autoValidate,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            size: 48,
            color: AppColors.primary,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Enter your verification code',
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          _buildRequestNotice(textTheme),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Enter the 6-digit code from your SMS. It expires 15 minutes '
            'after it was issued.',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.onSurfaceMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _otpController,
            label: '6-digit code',
            hint: '123456',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.pin_outlined,
            enabled: !_submitting,
            validator: (value) =>
                _serverErrors['otp'] ??
                (value == null || !RegExp(r'^\d{6}$').hasMatch(value)
                    ? 'Enter the 6-digit code from your SMS.'
                    : null),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: _passwordController,
            label: 'New password',
            hint: 'At least 8 characters',
            obscureText: true,
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.lock_outline_rounded,
            enabled: !_submitting,
            validator: (value) =>
                _serverErrors['password'] ??
                Validators.password(value, minLength: 8),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: _confirmationController,
            label: 'Confirm new password',
            obscureText: true,
            textInputAction: TextInputAction.done,
            prefixIcon: Icons.lock_reset_rounded,
            enabled: !_submitting,
            validator: (value) =>
                _serverErrors['password_confirmation'] ??
                Validators.confirmPassword(value, _passwordController.text),
            onFieldSubmitted: (_) => _resetPassword(),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'Change password',
            onPressed: _submitting ? null : _resetPassword,
            isLoading: _submitting,
            icon: Icons.check_rounded,
          ),
          const SizedBox(height: AppSpacing.xs),
          TextButton(
            onPressed: _resending || _submitting ? null : _resendCode,
            child: _resending
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Resend code'),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Wait 5 minutes between requests, up to 5 codes in 12 hours. Five '
            'incorrect code entries lock password reset for 12 hours.',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.onSurfaceSubtle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestNotice(TextTheme textTheme) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.successSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.mark_email_read_outlined,
            color: AppColors.success,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Request received',
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'If an account matches $_maskedEmail, a code will be sent '
                  'to its registered phone. Delivery may take a few minutes. If '
                  'you requested a code in the last 5 minutes, use that code.',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess(TextTheme textTheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 64,
          color: AppColors.success,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Password updated',
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Your password has been changed. Sign in using your new password.',
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.onSurfaceMuted,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: 'Return to sign in',
          onPressed: () => context.go(RouteNames.login),
          icon: Icons.login_rounded,
        ),
      ],
    );
  }
}
