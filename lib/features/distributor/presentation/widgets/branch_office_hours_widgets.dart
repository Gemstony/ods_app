import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/branch_operating_hours.dart';
import '../../../../data/models/branch.dart';

class BranchOfficeHoursStatus extends StatelessWidget {
  final Branch? branch;
  final DateTime? now;
  final bool compact;

  const BranchOfficeHoursStatus({
    super.key,
    required this.branch,
    this.now,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final configured = BranchOperatingHours.isConfigured(branch);
    final available = BranchOperatingHours.acceptsRequests(branch, now: now);
    final color =
        !configured || available ? AppColors.primary : AppColors.error;
    final label = !configured
        ? context.l10n.hoursNotSet
        : available
            ? context.l10n.openNow
            : context.l10n.closedNow;

    return Container(
      padding: EdgeInsets.all(compact ? AppSpacing.xs : AppSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            !configured
                ? Icons.info_outline_rounded
                : available
                    ? Icons.check_circle_outline_rounded
                    : Icons.schedule_rounded,
            color: color,
            size: compact ? 18 : 20,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  BranchOperatingHours.statusMessage(branch, now: now),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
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

class BranchOfficeHoursTable extends StatelessWidget {
  final Branch branch;
  final DateTime? now;

  const BranchOfficeHoursTable({
    super.key,
    required this.branch,
    this.now,
  });

  @override
  Widget build(BuildContext context) {
    final time = now ?? BranchOperatingHours.tanzaniaNow();
    final today = BranchOperatingHours.days[time.weekday - 1].$1;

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
              Expanded(
                child: Text(
                  branch.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Text(
                branch.code,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.onSurfaceMuted,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            branch.address,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          BranchOfficeHoursStatus(branch: branch, now: time),
          const SizedBox(height: AppSpacing.sm),
          for (final (day, label) in BranchOperatingHours.days)
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.xs,
                horizontal: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: day == today
                    ? AppColors.primary.withValues(alpha: 0.07)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: day == today
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                    ),
                  ),
                  Text(
                    BranchOperatingHours.hoursForDay(branch, day),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: BranchOperatingHours.hoursForDay(
                                    branch,
                                    day,
                                  ) ==
                                  context.l10n.closed
                              ? AppColors.onSurfaceMuted
                              : AppColors.onSurface,
                          fontWeight: FontWeight.w600,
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
