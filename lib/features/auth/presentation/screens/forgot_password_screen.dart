import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../widgets/widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  late final AuthRepository _authRepository;

  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  String? _emailServerError;

  @override
  void initState() {
    super.initState();
    _authRepository = AuthRepository();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _requestCode() async {
    setState(() => _emailServerError = null);
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      return;
    }

    setState(() => _submitting = true);
    final email = _emailController.text.trim();
    final result = await _authRepository.requestPasswordResetOtp(email: email);

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (_) => context.go(RouteNames.resetPassword, extra: email),
      onFailure: (Failure failure) {
        final emailError = failure.fieldErrors['email'];
        if (emailError != null && emailError.isNotEmpty) {
          setState(() {
            _emailServerError = emailError.first;
            _autoValidate = AutovalidateMode.onUserInteraction;
          });
          _formKey.currentState?.validate();
          _showFailure(failure);
          return;
        }

        _showFailure(failure);
      },
    );
  }

  void _showFailure(Failure failure) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: AppColors.error,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.forgotPassword),
        leading: IconButton(
          tooltip: context.l10n.backToSignIn,
          icon: const Icon(Icons.arrow_back),
          onPressed: _submitting ? null : () => context.go(RouteNames.login),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenH),
          child: Form(
            key: _formKey,
            autovalidateMode: _autoValidate,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.sms_outlined,
                  size: 48,
                  color: AppColors.primary,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  context.l10n.resetYourPassword,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.l10n.enterTheEmailAddressOnYourOdsAccountIf,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  controller: _emailController,
                  label: context.l10n.email,
                  hint: context.l10n.nameExampleCom,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  prefixIcon: Icons.email_outlined,
                  enabled: !_submitting,
                  validator: (value) =>
                      _emailServerError ?? Validators.email(value),
                  onFieldSubmitted: (_) => _requestCode(),
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: context.l10n.sendVerificationCode,
                  onPressed: _submitting ? null : _requestCode,
                  isLoading: _submitting,
                  icon: Icons.send_rounded,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  context.l10n.wait5MinutesBetweenRequestsUpTo5Codes,
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceSubtle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
