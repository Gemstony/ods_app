import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/branch.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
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
    if (_branches.isEmpty) {
      return EmptyView(
        title: context.l10n.noActiveOffices,
        subtitle: context.l10n.thereAreNoActivePickupBranchesToShow,
        icon: Icons.schedule_outlined,
      );
    }

    return RefreshIndicator(
      onRefresh: _loadBranches,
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
          for (final branch in _branches) ...[
            BranchOfficeHoursTable(branch: branch),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}
