import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ods_app/features/owner/presentation/providers/owner_branch_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/branch.dart';
import '../../../../widgets/widgets.dart';
import 'branch_detail_screen.dart';
import 'branch_form_screen.dart';

class OwnerBranchesTab extends ConsumerWidget {
  const OwnerBranchesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchesAsync = ref.watch(ownerBranchesProvider);

    return branchesAsync.when(
      loading: () => LoadingView(message: context.l10n.loadingBranches),
      error: (e, _) => ErrorView(
        message: context.l10n.couldNotLoadBranchesPleaseTryAgain,
        onRetry: () => ref.invalidate(ownerBranchesProvider),
      ),
      data: (branches) {
        if (branches.isEmpty) {
          return _EmptyBranches(
            onCreate: () => _openForm(context),
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(ownerBranchesProvider);
            await ref.read(ownerBranchesProvider.future);
          },
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.screenH),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: branches.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (_, i) => _BranchCard(
              branch: branches[i],
              onTap: () => _openDetail(context, branches[i].id),
            ),
          ),
        );
      },
    );
  }

  void _openForm(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const BranchFormScreen(),
    ));
  }

  void _openDetail(BuildContext context, int id) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => BranchDetailScreen(branchId: id),
    ));
  }
}

// ─────────────────────────────────────────────────────────────────────
// Empty state
// ─────────────────────────────────────────────────────────────────────

class _EmptyBranches extends StatelessWidget {
  final VoidCallback onCreate;
  const _EmptyBranches({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return EmptyView(
      title: context.l10n.noBranchesYet,
      subtitle: context.l10n.addYourFirstBranchToStartReceivingDeliveries,
      icon: Icons.store_rounded,
      action: SizedBox(
        width: 200,
        child: AppButton(
          label: context.l10n.addFirstBranch,
          onPressed: onCreate,
          icon: Icons.add,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Branch card
// ─────────────────────────────────────────────────────────────────────

class _BranchCard extends StatelessWidget {
  final Branch branch;
  final VoidCallback onTap;
  const _BranchCard({required this.branch, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      branch.name,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  StatusChip(
                    label: branch.isActive ? context.l10n.active : context.l10n.inactive,
                    type: branch.isActive
                        ? StatusType.success
                        : StatusType.neutral,
                    isCompact: true,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                branch.code,
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Icon(
                    Icons.place_outlined,
                    size: 14,
                    color: AppColors.onSurfaceMuted,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Expanded(
                    child: Text(
                      branch.address,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: AppColors.onSurfaceSubtle,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
