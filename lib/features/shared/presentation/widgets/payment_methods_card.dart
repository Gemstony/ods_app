import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ods_app/l10n/messages.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/payment_method.dart';
import '../../../../data/repositories/payment_method_repository.dart';
import '../../../../widgets/widgets.dart';

/// Dynamic payment-method management card shown in the Payments section
/// of the settings tab. Replaces the old hardcoded
/// `payments.enabled_methods` chip list.
///
/// Two groups:
///   - Online payment — system methods (ClickPesa USSD push) carry a
///     "System" badge; they can be toggled but never edited or deleted.
///   - Custom payment methods — owner/manager-managed offline methods with
///     add, edit, activate/deactivate, and delete actions.
///
/// Used by both the owner and the manager settings tabs — the caller
/// passes the role-appropriate [methodsProvider] and [repositoryProvider]
/// (`/owner/payment-methods` vs `/manager/payment-methods`).
class PaymentMethodsCard extends ConsumerStatefulWidget {
  const PaymentMethodsCard({
    super.key,
    required this.methodsProvider,
    required this.repositoryProvider,
  });

  /// Feeds the method list — e.g. `ownerPaymentMethodsProvider` or
  /// `managerPaymentMethodsProvider`.
  final FutureProvider<List<PaymentMethod>> methodsProvider;

  /// Repository for create/update/delete — e.g.
  /// `paymentMethodRepositoryProvider` or
  /// `managerPaymentMethodRepositoryProvider`.
  final Provider<PaymentMethodRepository> repositoryProvider;

  @override
  ConsumerState<PaymentMethodsCard> createState() => _PaymentMethodsCardState();
}

class _PaymentMethodsCardState extends ConsumerState<PaymentMethodsCard> {
  /// IDs with an in-flight toggle/delete — their controls stay disabled.
  final Set<int> _busy = {};

  // ─── Actions ───────────────────────────────────────────────

  Future<void> _toggle(PaymentMethod method) async {
    setState(() => _busy.add(method.id));

    final repo = ref.read(widget.repositoryProvider);
    final result = await repo.update(method.id, isActive: !method.isActive);

    if (!mounted) return;
    setState(() => _busy.remove(method.id));

    result.fold(
      onSuccess: (_) => ref.invalidate(widget.methodsProvider),
      onFailure: (failure) => _showError(failure.message),
    );
  }

  Future<void> _delete(PaymentMethod method) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(context.l10n.deletePaymentMethodTitle),
        content: Text(
          context.l10n.thisPaymentMethodWillBePermanentlyRemoved,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(d).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.of(d).pop(true),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy.add(method.id));
    final repo = ref.read(widget.repositoryProvider);
    final result = await repo.delete(method.id);

    if (!mounted) return;
    setState(() => _busy.remove(method.id));

    result.fold(
      onSuccess: (_) {
        ref.invalidate(widget.methodsProvider);
        _showOk(context.l10n.paymentMethodDeleted);
      },
      onFailure: (failure) => _showError(failure.message),
    );
  }

  Future<void> _openEditor({PaymentMethod? existing}) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      builder: (_) => _PaymentMethodSheet(
        existing: existing,
        repositoryProvider: widget.repositoryProvider,
      ),
    );
    if (saved != true || !mounted) return;

    ref.invalidate(widget.methodsProvider);
    _showOk(existing == null
        ? context.l10n.paymentMethodAdded
        : context.l10n.paymentMethodUpdated);
  }

  void _showOk(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ));
  }

  // ─── Build ─────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final methodsAsync = ref.watch(widget.methodsProvider);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: methodsAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => ErrorView(
          message: context.l10n.couldNotLoadPaymentMethods,
          onRetry: () => ref.invalidate(widget.methodsProvider),
        ),
        data: (methods) => _buildContent(methods),
      ),
    );
  }

  Widget _buildContent(List<PaymentMethod> methods) {
    final text = Theme.of(context).textTheme;
    final system = methods.where((m) => m.isSystem).toList(growable: false);
    final custom = methods.where((m) => !m.isSystem).toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.paymentMethods,
          style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          context.l10n.chooseWhichPaymentMethodsAreAvailableWhenRecording,
          style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
        ),
        const SizedBox(height: AppSpacing.md),

        // ─── Online payment (system) ─────────────────────────
        _GroupLabel(label: context.l10n.onlinePayment),
        const SizedBox(height: AppSpacing.xs),
        for (final m in system) ...[
          _MethodTile(
            method: m,
            busy: _busy.contains(m.id),
            onToggle: () => _toggle(m),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],

        const SizedBox(height: AppSpacing.sm),
        const Divider(height: 1),
        const SizedBox(height: AppSpacing.sm),

        // ─── Custom payment methods ──────────────────────────
        _GroupLabel(label: context.l10n.customPaymentMethods),
        const SizedBox(height: AppSpacing.xs),
        if (custom.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              context.l10n.noCustomPaymentMethodsYet,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
              ),
            ),
          )
        else
          for (final m in custom) ...[
            _MethodTile(
              method: m,
              busy: _busy.contains(m.id),
              onToggle: () => _toggle(m),
              onEdit: () => _openEditor(existing: m),
              onDelete: () => _delete(m),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],

        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: context.l10n.addPaymentMethod,
          variant: AppButtonVariant.secondary,
          size: AppButtonSize.small,
          onPressed: _openEditor,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Group label + method tile
// ─────────────────────────────────────────────────────────────

class _GroupLabel extends StatelessWidget {
  final String label;
  const _GroupLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.onSurfaceSubtle,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final PaymentMethod method;
  final bool busy;
  final VoidCallback onToggle;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const _MethodTile({
    required this.method,
    required this.busy,
    required this.onToggle,
    this.onEdit,
    this.onDelete,
  });

  /// "0754 123 456 · ODS Logistics Ltd" — the destination the payer sends
  /// money to. Rendered only when at least one part is recorded.
  String? get _destinationLabel {
    final parts = [
      if (method.paymentNumber?.isNotEmpty == true) method.paymentNumber!,
      if (method.paymentName?.isNotEmpty == true) method.paymentName!,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final editable = onEdit != null || onDelete != null;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: AppColors.primary.withValues(alpha: 0.12),
          child: Icon(
            method.isSystem
                ? Icons.smartphone_rounded
                : Icons.payments_outlined,
            color: AppColors.primary,
            size: 16,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      method.name,
                      style: text.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (method.isSystem) ...[
                    const SizedBox(width: AppSpacing.xs),
                    StatusChip(
                      label: context.l10n.system,
                      type: StatusType.info,
                      isCompact: true,
                    ),
                  ],
                ],
              ),
              if (method.description != null && method.description!.isNotEmpty)
                Text(
                  method.description!,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              if (_destinationLabel != null)
                Text(
                  _destinationLabel!,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Switch.adaptive(
          value: method.isActive,
          onChanged: busy ? null : (_) => onToggle(),
        ),
        if (editable)
          PopupMenuButton<String>(
            enabled: !busy,
            icon: const Icon(Icons.more_vert, size: 20),
            onSelected: (v) {
              if (v == 'edit') onEdit?.call();
              if (v == 'delete') onDelete?.call();
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'edit',
                child: Text(context.l10n.editPaymentMethod),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  context.l10n.delete,
                  style: const TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Add / edit sheet
// ─────────────────────────────────────────────────────────────

/// Modal sheet for creating or renaming a custom payment method.
/// Pops with `true` on success.
class _PaymentMethodSheet extends ConsumerStatefulWidget {
  final PaymentMethod? existing;
  final Provider<PaymentMethodRepository> repositoryProvider;

  const _PaymentMethodSheet({
    this.existing,
    required this.repositoryProvider,
  });

  @override
  ConsumerState<_PaymentMethodSheet> createState() =>
      _PaymentMethodSheetState();
}

class _PaymentMethodSheetState extends ConsumerState<_PaymentMethodSheet> {
  late final TextEditingController _name;
  late final TextEditingController _paymentNumber;
  late final TextEditingController _paymentName;
  late final TextEditingController _description;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _paymentNumber =
        TextEditingController(text: widget.existing?.paymentNumber ?? '');
    _paymentName =
        TextEditingController(text: widget.existing?.paymentName ?? '');
    _description =
        TextEditingController(text: widget.existing?.description ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _paymentNumber.dispose();
    _paymentName.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    if (name.length < 2) {
      setState(() => _error = context.l10n.paymentMethodNameIsRequired);
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    String? nullIfEmpty(String s) => s.trim().isEmpty ? null : s.trim();

    final repo = ref.read(widget.repositoryProvider);
    final result = widget.existing == null
        ? await repo.create(
            name: name,
            description: nullIfEmpty(_description.text),
            paymentNumber: nullIfEmpty(_paymentNumber.text),
            paymentName: nullIfEmpty(_paymentName.text),
          )
        : await repo.update(
            widget.existing!.id,
            name: name,
            description: nullIfEmpty(_description.text),
            paymentNumber: nullIfEmpty(_paymentNumber.text),
            paymentName: nullIfEmpty(_paymentName.text),
          );

    if (!mounted) return;
    setState(() => _submitting = false);

    result.fold(
      onSuccess: (_) => Navigator.of(context).pop(true),
      onFailure: (failure) => setState(() => _error = failure.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final editing = widget.existing != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          top: AppSpacing.md,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 40,
              height: 4,
              alignment: Alignment.center,
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
            Text(
              editing
                  ? context.l10n.editPaymentMethod
                  : context.l10n.addPaymentMethod,
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _name,
              label: context.l10n.name,
              hint: context.l10n.paymentMethodNameHint,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _paymentNumber,
              label: context.l10n.paymentNumber,
              hint: context.l10n.paymentNumberHint,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _paymentName,
              label: context.l10n.paymentName,
              hint: context.l10n.paymentNameHint,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _description,
              label: context.l10n.descriptionOptional,
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                _error!,
                style: text.bodySmall?.copyWith(color: AppColors.error),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label:
                  editing ? context.l10n.save : context.l10n.addPaymentMethod,
              onPressed: _submitting ? null : _submit,
              isLoading: _submitting,
            ),
          ],
        ),
      ),
    );
  }
}
