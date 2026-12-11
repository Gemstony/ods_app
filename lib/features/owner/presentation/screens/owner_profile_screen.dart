import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/auth/auth_user.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/widgets/profile_actions_card.dart';
import '../../../shared/presentation/widgets/theme_preference_card.dart';

class OwnerProfileScreen extends ConsumerWidget {
  const OwnerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.myProfile)),
      body: user == null
          ? Center(
              child: Text(
                context.l10n.yourProfileInformationIsUnavailable,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceMuted,
                    ),
              ),
            )
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenH),
                children: [
                  _OwnerIdentityCard(user: user),
                  const SizedBox(height: AppSpacing.lg),
                  _ProfileSection(
                    icon: Icons.contact_mail_outlined,
                    title: context.l10n.contact,
                    children: [
                      _ProfileDetail(label: context.l10n.email, value: user.email),
                      _ProfileDetail(label: context.l10n.phone, value: user.phone),
                      _ProfileDetail(
                        label: context.l10n.emailStatus,
                        value: user.emailVerifiedAt == null
                            ? context.l10n.notVerified
                            : context.l10n.verified,
                        valueColor: user.emailVerifiedAt == null
                            ? AppColors.warning
                            : AppColors.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _ProfileSection(
                    icon: Icons.badge_outlined,
                    title: context.l10n.account,
                    children: [
                      _ProfileDetail(label: context.l10n.accountId, value: '#${user.id}'),
                      _ProfileDetail(
                        label: context.l10n.role,
                        value: _roleLabel(user.role),
                      ),
                      _ProfileDetail(
                        label: context.l10n.memberSince,
                        value: _formatDate(user.createdAt),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const ProfileActionsCard(),
                  const SizedBox(height: AppSpacing.xl),
                  const ThemePreferenceCard(),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
    );
  }

  static String _roleLabel(String role) {
    if (role.isEmpty) return messages.user;
    return messages.codeLabel(role);
  }

  static String _formatDate(DateTime? date) {
    if (date == null) return messages.notAvailable;
    final local = date.toLocal();
    return '${local.day}/${local.month}/${local.year}';
  }
}

class _OwnerIdentityCard extends StatelessWidget {
  const _OwnerIdentityCard({required this.user});

  final AuthUser user;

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
            radius: 30,
            backgroundColor: AppColors.primary,
            child: Text(
              _initials(user.name),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    _RoleBadge(label: OwnerProfileScreen._roleLabel(user.role)),
                    const SizedBox(width: AppSpacing.xs),
                    StatusChip(
                      label: _statusLabel(user.status),
                      type: user.isActive
                          ? StatusType.success
                          : StatusType.warning,
                      isCompact: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  static String _statusLabel(String status) {
    switch (status) {
      case 'active':
        return messages.active;
      case 'pending':
        return messages.pending;
      case 'suspended':
        return messages.suspended;
      case 'deactivated':
        return messages.deactivated;
      default:
        return status.isEmpty ? messages.unknown : status;
    }
  }
}

class _RoleBadge extends StatelessWidget {
  const _RoleBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({
    required this.icon,
    required this.title,
    required this.children,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ...children,
        ],
      ),
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 118,
            child: Text(
              label,
              style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: text.bodyMedium?.copyWith(
                color: valueColor ?? AppColors.onSurface,
                fontWeight:
                    valueColor == null ? FontWeight.w500 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
