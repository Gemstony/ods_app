import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/rider_assignment_option.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/screens/delivery_detail_screen.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../providers/manager_delivery_providers.dart';
import '../providers/manager_packages_providers.dart';

/// Manager's physical inventory view.
///
/// Shows deliveries sitting at the branch waiting for a Rider, ordered
/// oldest-first, with per-package aging. Filters by age bucket so
/// managers can focus on what's been sitting too long.
class ManagerPackagesTab extends ConsumerStatefulWidget {
  const ManagerPackagesTab({super.key});

  @override
  ConsumerState<ManagerPackagesTab> createState() => _ManagerPackagesTabState();
}

class _ManagerPackagesTabState extends ConsumerState<ManagerPackagesTab> {
  final Set<int> _assigningPackageIds = <int>{};

  @override
  Widget build(BuildContext context) {
    final packagesAsync = ref.watch(managerPackagesProvider);
    final filter = ref.watch(packageAgeFilterProvider);

    return Column(
      children: [
        Container(
          color: AppColors.surface,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH,
            AppSpacing.md,
            AppSpacing.screenH,
            AppSpacing.xs,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Summary from unfiltered data — fetched independently of
              // the filter so counts are always accurate.
              packagesAsync.maybeWhen(
                data: (_) => _SummaryBanner(
                  packages: ref.watch(managerPackagesProvider).valueOrNull ??
                      const [],
                ),
                orElse: () => const SizedBox.shrink(),
              ),
              const SizedBox(height: AppSpacing.sm),
              _AgeFilterChips(current: filter),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: packagesAsync.when(
            loading: () => LoadingView(message: context.l10n.loadingPackages),
            error: (_, __) => ErrorView(
              message: context.l10n.couldNotLoadPackagesAtBranch,
              onRetry: () => ref.invalidate(managerPackagesProvider),
            ),
            data: (packages) {
              if (packages.isEmpty) {
                return EmptyView(
                  title: context.l10n.noPackagesAtBranch,
                  subtitle: filter == PackageAgeFilter.all
                      ? context
                          .l10n.paidDeliveriesWaitingForARiderWillAppearHere
                      : context.l10n.noPackagesMatchThisFilter,
                  icon: Icons.inventory_2_outlined,
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(managerPackagesProvider);
                  await ref.read(managerPackagesProvider.future);
                },
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.screenH),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: packages.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, i) {
                    final pkg = packages[i];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DeliveryCard(
                          delivery: pkg,
                          showDistributorName: true,
                          trailing: _AgingChip(hours: pkg.hoursAtBranch),
                          onTap: () => _openDetail(context, ref, pkg),
                        ),
                        _assignmentPanel(pkg),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _assignmentPanel(Delivery package) {
    final isAssigned = package.status == DeliveryStatus.assigned;
    final canAssign = _canBeRiderAssigned(package.serviceType) &&
        package.riderId == null &&
        (package.status == DeliveryStatus.paid ||
            package.status == DeliveryStatus.batched);
    final canReassign = _canBeRiderAssigned(package.serviceType) &&
        isAssigned &&
        package.acceptedAt == null &&
        package.riderId != null;
    final isBusy = _assigningPackageIds.contains(package.id);

    if (!canAssign && !canReassign) return const SizedBox.shrink();

    final riderName =
        package.riderName ?? context.l10n.riderById(package.riderId ?? '');
    final title = canReassign
        ? context.l10n.awaitingRiderAcceptance
        : context.l10n.readyForARider;
    final detail = canReassign
        ? context.l10n.assignedToWaitingInTheRiderTasksTab(riderName)
        : context.l10n.noRiderAssignedYet;

    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.xs),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        children: [
          Icon(
            canReassign
                ? Icons.pending_actions_rounded
                : Icons.person_add_alt_1,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilledButton.tonalIcon(
            key: Key('assign-package-${package.id}'),
            onPressed: isBusy ? null : () => _assignPackage(package),
            icon: isBusy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    canReassign
                        ? Icons.swap_horiz_rounded
                        : Icons.person_add_alt_1_rounded,
                  ),
            label: Text(canReassign
                ? context.l10n.changeRider
                : context.l10n.assignRider),
          ),
        ],
      ),
    );
  }

  bool _canBeRiderAssigned(ServiceType serviceType) =>
      serviceType == ServiceType.receive || serviceType == ServiceType.send;

  Future<void> _assignPackage(Delivery package) async {
    if (_assigningPackageIds.contains(package.id)) return;
    setState(() => _assigningPackageIds.add(package.id));

    try {
      final ridersResult =
          await ref.read(staffRepositoryProvider).listAvailableRiders();
      if (!mounted) return;

      List<RiderAssignmentOption>? riders;
      String? ridersError;
      ridersResult.fold(
        onSuccess: (value) => riders = value,
        onFailure: (failure) => ridersError = failure.message,
      );

      if (ridersError != null) {
        _showSnackbar(ridersError!);
        return;
      }
      if (riders!.isEmpty) {
        _showSnackbar(messages.noActiveRidersAreAvailableAtThisBranch);
        return;
      }

      setState(() => _assigningPackageIds.remove(package.id));
      final selectedRider = await _showRiderPicker(package, riders!);
      if (selectedRider == null || !mounted) return;

      setState(() => _assigningPackageIds.add(package.id));
      final result = await ref
          .read(deliveryRepositoryProvider)
          .assignManagerPackageToRider(package.id, selectedRider.id);
      if (!mounted) return;

      result.fold(
        onSuccess: (_) {
          ref.invalidate(managerPackagesProvider);
          _showSnackbar(
            messages.riderAssignmentConfirmation(selectedRider.name),
          );
        },
        onFailure: (failure) {
          ref.invalidate(managerPackagesProvider);
          _showSnackbar(failure.message);
        },
      );
    } finally {
      if (mounted) {
        setState(() => _assigningPackageIds.remove(package.id));
      }
    }
  }

  Future<RiderAssignmentOption?> _showRiderPicker(
    Delivery package,
    List<RiderAssignmentOption> riders,
  ) {
    return showModalBottomSheet<RiderAssignmentOption>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        RiderAssignmentOption? selectedRider;
        final isReassignment = package.status == DeliveryStatus.assigned;
        final currentRiderName =
            package.riderName ?? context.l10n.riderById(package.riderId ?? '');

        return StatefulBuilder(
          builder: (context, setModalState) => Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.82,
            ),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenH,
              AppSpacing.md,
              AppSpacing.screenH,
              AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSpacing.radiusXl),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  isReassignment
                      ? context.l10n.changeAssignedRider
                      : context.l10n.assignARider,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  context.l10n
                      .availableRiderCount(package.trackingId, riders.length),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                ),
                if (isReassignment) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.warningSurface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Text(
                      context.l10n
                          .riderReassignmentExplanation(currentRiderName),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: riders.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.xs),
                    itemBuilder: (context, index) {
                      final rider = riders[index];
                      final isSelected = selectedRider?.id == rider.id;

                      return Material(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.08)
                            : Colors.white,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        child: InkWell(
                          key: Key('rider-option-${rider.id}'),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                          onTap: () => setModalState(
                            () => selectedRider = rider,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor:
                                      AppColors.primary.withValues(alpha: 0.12),
                                  foregroundColor: AppColors.primary,
                                  child: Text(
                                    rider.name.isEmpty
                                        ? 'R'
                                        : rider.name[0].toUpperCase(),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        rider.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      Text(
                                        rider.phone,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: AppColors.onSurfaceMuted,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  isSelected
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.onSurfaceMuted,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      child: Text(context.l10n.cancel),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('confirm-package-assignment'),
                        onPressed: selectedRider == null
                            ? null
                            : () =>
                                Navigator.of(sheetContext).pop(selectedRider),
                        icon: Icon(
                          isReassignment
                              ? Icons.swap_horiz_rounded
                              : Icons.person_add_alt_1_rounded,
                        ),
                        label: Text(
                          isReassignment
                              ? context.l10n.changeAssignment
                              : context.l10n.assignPackage,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openDetail(
    BuildContext context,
    WidgetRef ref,
    Delivery delivery,
  ) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DeliveryDetailScreen(
        delivery: delivery,
        showManagerVerification: true,
        onRefresh: () async {
          try {
            ref.invalidate(managerDeliveryDetailProvider(delivery.id));
            return await ref.read(
              managerDeliveryDetailProvider(delivery.id).future,
            );
          } catch (_) {
            return null;
          }
        },
      ),
    ));
  }
}

// ─────────────────────────────────────────────────────────────
// Summary banner
// ─────────────────────────────────────────────────────────────

class _SummaryBanner extends StatelessWidget {
  final List<Delivery> packages;
  const _SummaryBanner({required this.packages});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final total = packages.length;
    final fresh = packages.where((d) => d.packageAge == 'fresh').length;
    final aging = packages.where((d) => d.packageAge == 'aging').length;
    final stale = packages.where((d) => d.packageAge == 'stale').length;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: stale > 0 ? AppColors.error : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.inventory_2_rounded,
                size: 18,
                color: stale > 0 ? AppColors.error : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                context.l10n.branchPackageCount(total),
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              _MiniStat(
                label: context.l10n.fresh,
                value: fresh,
                color: AppColors.success,
              ),
              _MiniStat(
                label: context.l10n.aging,
                value: aging,
                color: AppColors.warning,
              ),
              _MiniStat(
                label: context.l10n.stale,
                value: stale,
                color: AppColors.error,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$value $label',
            style: text.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Age filter chips
// ─────────────────────────────────────────────────────────────

class _AgeFilterChips extends ConsumerWidget {
  final PackageAgeFilter current;
  const _AgeFilterChips({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _chip(ref, context.l10n.all, PackageAgeFilter.all),
          const SizedBox(width: AppSpacing.xs),
          _chip(ref, context.l10n.fresh, PackageAgeFilter.fresh),
          const SizedBox(width: AppSpacing.xs),
          _chip(ref, context.l10n.aging, PackageAgeFilter.aging),
          const SizedBox(width: AppSpacing.xs),
          _chip(ref, context.l10n.stale, PackageAgeFilter.stale),
        ],
      ),
    );
  }

  Widget _chip(WidgetRef ref, String label, PackageAgeFilter value) {
    return ChoiceChip(
      label: Text(label),
      selected: current == value,
      onSelected: (_) {
        ref.read(packageAgeFilterProvider.notifier).state = value;
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Aging chip shown in DeliveryCard's trailing slot
// ─────────────────────────────────────────────────────────────

class _AgingChip extends StatelessWidget {
  final int? hours;
  const _AgingChip({required this.hours});

  @override
  Widget build(BuildContext context) {
    if (hours == null) return const SizedBox.shrink();
    final (color, label) = _colorAndLabel(hours!);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hours! > 24)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Icon(
              Icons.warning_amber_rounded,
              size: 14,
              color: color,
            ),
          ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }

  (Color, String) _colorAndLabel(int h) {
    if (h < 4) {
      return (AppColors.success, messages.hAtBranch(h));
    }
    if (h <= 24) {
      return (AppColors.warning, messages.hAtBranch(h));
    }
    final days = h ~/ 24;
    return (
      AppColors.error,
      days == 1 ? messages.oneDayAtBranch : messages.dAtBranch(days),
    );
  }
}
