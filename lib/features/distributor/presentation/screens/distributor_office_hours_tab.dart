import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/branch.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/widgets/payment_methods_info_card.dart';
import '../providers/payment_flow_providers.dart';
import '../widgets/branch_office_hours_widgets.dart';

class DistributorOfficeHoursTab extends ConsumerStatefulWidget {
  const DistributorOfficeHoursTab({super.key});

  @override
  ConsumerState<DistributorOfficeHoursTab> createState() =>
      _DistributorOfficeHoursTabState();
}

class _DistributorOfficeHoursTabState
    extends ConsumerState<DistributorOfficeHoursTab> {
  List<Branch> _branches = const [];
  Failure? _failure;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadBranches();
  }

  Future<void> _loadBranches() async {
    setState(() {
      _loading = true;
      _failure = null;
    });
    final result =
        await ref.read(branchRepositoryProvider).listAvailableForPickup();
    if (!mounted) return;

    result.fold(
      onSuccess: (branches) => setState(() {
        _branches = branches;
        _loading = false;
      }),
      onFailure: (failure) => setState(() {
        _failure = failure;
        _loading = false;
      }),
    );
  }

  Future<void> _refresh() async {
    ref.invalidate(distributorPaymentMethodsProvider);
    await _loadBranches();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return LoadingView(message: context.l10n.loadingOfficeHours);
    }
    if (_failure != null) {
      return ErrorView(
        message: context.l10n.couldNotLoadOfficeHours,
        onRetry: _loadBranches,
      );
    }

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenH),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Text(
            context.l10n.officeHours,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            context.l10n.checkEachActiveBranchBeforeStartingADeliveryTimes,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (_branches.isEmpty)
            _NoOfficesCard()
          else
            for (final branch in _branches) ...[
              BranchOfficeHoursTable(branch: branch),
              const SizedBox(height: AppSpacing.md),
            ],
          const SizedBox(height: AppSpacing.lg),
          PaymentMethodsInfoCard(
            methodsProvider: distributorPaymentMethodsProvider,
          ),
        ],
      ),
    );
  }
}

/// Compact empty state shown when no active branches exist — kept slim so
/// the payment-methods card below it stays visible.
class _NoOfficesCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primary.withValues(alpha: 0.12),
            child: const Icon(
              Icons.schedule_outlined,
              color: AppColors.primary,
              size: 16,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.noActiveOffices,
                  style: text.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  context.l10n.thereAreNoActivePickupBranchesToShow,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
