import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/external_launcher.dart';
import '../../../../data/models/delivery.dart';
import '../../../../widgets/widgets.dart';

/// Full-detail view for an active rider delivery, opened by tapping a
/// card on the Active tab.
///
/// Shows everything the rider needs in the field:
///   - Pickup endpoint (branch/address, contact phone, call + navigate)
///   - Drop-off endpoint (address or region/district/bus stop,
///     recipient name + phone, call + navigate)
///   - Package contents (items, notes, package age)
///
/// "Navigate" hands off to Google Maps via [launchGoogleMapsDirections]
/// using the coordinates recorded on the delivery — the rider lands on
/// the exact pin, not a geocoded guess.
class RiderDeliveryDetailsSheet extends StatelessWidget {
  final Delivery delivery;

  const RiderDeliveryDetailsSheet({super.key, required this.delivery});

  static Future<void> show(
    BuildContext context, {
    required Delivery delivery,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RiderDeliveryDetailsSheet(delivery: delivery),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Material(
          color: AppColors.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusXl),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.xs,
                AppSpacing.screenH,
                AppSpacing.lg,
              ),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // ─── Header ────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: const Icon(
                          Icons.delivery_dining_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              delivery.trackingId,
                              style: text.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              context.l10n.deliveryLabel(delivery.serviceType.displayLabel),
                              style: text.bodySmall?.copyWith(
                                color: AppColors.onSurfaceMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      DeliveryStatusChip(status: delivery.status),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // ─── Pickup endpoint ───────────────────────────
                _EndpointSection(
                  title: context.l10n.pickup,
                  icon: Icons.warehouse_outlined,
                  accent: AppColors.primary,
                  address: _pickupAddress(),
                  latitude: delivery.pickupLatitude,
                  longitude: delivery.pickupLongitude,
                  contactName: delivery.distributorName,
                  contactPhone: _pickupContactPhone(),
                  contactRoleLabel: context.l10n.distributor,
                  navigateLabel: context.l10n.navigateToPickup,
                  emptyLabel: context.l10n.pickupLocationNotRecorded,
                ),
                const SizedBox(height: AppSpacing.md),

                // ─── Drop-off endpoint ─────────────────────────
                _EndpointSection(
                  title: context.l10n.dropOff,
                  icon: Icons.place_outlined,
                  accent: AppColors.accent,
                  address: _destinationAddress(),
                  latitude: delivery.destinationLatitude,
                  longitude: delivery.destinationLongitude,
                  contactName: _dropOffContactName(),
                  contactPhone: _dropOffContactPhone(),
                  contactRoleLabel: _dropOffContactRole(),
                  navigateLabel: context.l10n.navigateToDropOff,
                  emptyLabel: context.l10n.destinationNotRecorded,
                ),
                const SizedBox(height: AppSpacing.md),

                // ─── Package contents ──────────────────────────
                if (delivery.items != null && delivery.items!.isNotEmpty)
                  _PackageSection(delivery: delivery),

                // ─── Notes ────────────────────────────────────
                if (delivery.notes != null &&
                    delivery.notes!.trim().isNotEmpty) ...[
                  _SectionLabel(label: context.l10n.notes),
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Text(
                      delivery.notes!,
                      style: text.bodyMedium?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                // ─── Meta row ─────────────────────────────────
                _MetaRow(delivery: delivery),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Human-readable drop-off address. Regional deliveries may not have a
  /// street address — fall back to region/district/bus stop.
  String? _destinationAddress() {
    if (!delivery.isRegional) return delivery.destinationAddress;

    final parts = <String>[
      if (delivery.destinationAddress != null &&
          delivery.destinationAddress!.isNotEmpty)
        delivery.destinationAddress!,
      if (delivery.destinationRegion != null) delivery.destinationRegion!,
      if (delivery.destinationDistrict != null) delivery.destinationDistrict!,
      if (delivery.destinationBusStop != null) delivery.destinationBusStop!,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  String? _pickupAddress() {
    if (delivery.pickupAddress?.trim().isNotEmpty == true) {
      return delivery.pickupAddress;
    }

    final branchDetails = <String>[
      if (delivery.pickupBranchName?.trim().isNotEmpty == true)
        delivery.pickupBranchName!,
      if (delivery.pickupBranchAddress?.trim().isNotEmpty == true)
        delivery.pickupBranchAddress!,
    ];
    return branchDetails.isEmpty ? null : branchDetails.join('\n');
  }

  String? _pickupContactPhone() {
    if (delivery.distributorPhone?.trim().isNotEmpty == true) {
      return delivery.distributorPhone;
    }
    return delivery.pickupContactPhone;
  }

  String? _dropOffContactName() {
    return _nonEmpty(delivery.recipientName) ??
        _nonEmpty(delivery.distributorName);
  }

  String? _dropOffContactPhone() {
    return _nonEmpty(delivery.recipientPhone) ?? _pickupContactPhone();
  }

  String _dropOffContactRole() {
    return _nonEmpty(delivery.recipientName) != null ||
            _nonEmpty(delivery.recipientPhone) != null
        ? messages.recipient
        : messages.distributor;
  }

  String? _nonEmpty(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

// ─────────────────────────────────────────────────────────────
// Section label
// ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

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

// ─────────────────────────────────────────────────────────────
// Endpoint (pickup / drop-off) card
// ─────────────────────────────────────────────────────────────

class _EndpointSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color accent;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? contactName;
  final String? contactPhone;
  final String? contactRoleLabel;
  final String navigateLabel;
  final String emptyLabel;

  const _EndpointSection({
    required this.title,
    required this.icon,
    required this.accent,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.contactName,
    required this.contactPhone,
    required this.contactRoleLabel,
    required this.navigateLabel,
    required this.emptyLabel,
  });

  bool get _hasLocation =>
      (latitude != null && longitude != null) ||
      (address != null && address!.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.035),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: accent.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: accent),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          if (_hasLocation)
            Text(
              address ?? context.l10n.pinnedLocation,
              style: text.bodyMedium?.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            )
          else
            Text(
              emptyLabel,
              style: text.bodyMedium?.copyWith(
                color: AppColors.onSurfaceMuted,
                fontStyle: FontStyle.italic,
              ),
            ),

          // Contact person + phone
          if (contactName != null || contactPhone != null) ...[
            const SizedBox(height: AppSpacing.sm),
            if (contactRoleLabel != null)
              Text(
                contactRoleLabel!.toUpperCase(),
                style: text.labelSmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                ),
              ),
            const SizedBox(height: AppSpacing.xxs),
            Row(
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  size: 16,
                  color: AppColors.onSurfaceMuted,
                ),
                const SizedBox(width: AppSpacing.xxs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (contactName != null)
                        Text(
                          contactName!,
                          style: text.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                        ),
                      if (contactPhone != null)
                        InkWell(
                          onTap: () => _call(context, contactPhone!),
                          child: Text(
                            contactPhone!,
                            style: text.bodySmall?.copyWith(
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],

          // Action row: call + navigate
          if (_hasLocation || contactPhone != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                if (contactPhone != null)
                  Expanded(
                    child: _EndpointAction(
                      icon: Icons.call_rounded,
                      label: context.l10n.call,
                      onTap: () => _call(context, contactPhone!),
                    ),
                  ),
                if (contactPhone != null && _hasLocation)
                  const SizedBox(width: AppSpacing.xs),
                if (_hasLocation)
                  Expanded(
                    flex: 2,
                    child: _EndpointAction(
                      icon: Icons.navigation_rounded,
                      label: navigateLabel,
                      primary: true,
                      onTap: () => _navigate(context),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _navigate(BuildContext context) async {
    final ok = await launchGoogleMapsDirections(
      latitude: latitude,
      longitude: longitude,
      address: address,
    );
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenGoogleMaps)),
      );
    }
  }

  Future<void> _call(BuildContext context, String phone) async {
    final ok = await launchPhoneCall(phone);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenTheDialer)),
      );
    }
  }
}

class _EndpointAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool primary;
  final VoidCallback onTap;

  const _EndpointAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final child = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: primary ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: primary ? null : Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: primary ? Colors.white : AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.xxs),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: primary ? Colors.white : AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return child;
  }
}

// ─────────────────────────────────────────────────────────────
// Package contents
// ─────────────────────────────────────────────────────────────

class _PackageSection extends StatelessWidget {
  final Delivery delivery;

  const _PackageSection({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final items = delivery.items!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel(label: context.l10n.packageLabel(items.length)),
        const SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    color: AppColors.borderSubtle,
                  ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 18,
                        color: AppColors.onSurfaceMuted,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              items[i].displayLabel,
                              style: text.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurface,
                              ),
                            ),
                            if (items[i].notes != null &&
                                items[i].notes!.isNotEmpty)
                              Text(
                                items[i].notes!,
                                style: text.bodySmall?.copyWith(
                                  color: AppColors.onSurfaceMuted,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Meta row (distance, fee, package age)
// ─────────────────────────────────────────────────────────────

class _MetaRow extends StatelessWidget {
  final Delivery delivery;

  const _MetaRow({required this.delivery});

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      if (delivery.distanceKm != null)
        _MetaChip(
          icon: Icons.straighten_rounded,
          label: '${delivery.distanceKm!.toStringAsFixed(1)} km',
        ),
      if (delivery.hoursAtBranch != null)
        _MetaChip(
          icon: Icons.schedule_rounded,
          label: context.l10n.hAtBranch(delivery.hoursAtBranch!),
        ),
      _MetaChip(
        icon: Icons.payments_outlined,
        label: delivery.feeSummaryLabel,
      ),
    ];

    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final chip in chips)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              border: Border.all(color: AppColors.border),
            ),
            child: chip,
          ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.onSurfaceMuted),
        const SizedBox(width: AppSpacing.xxs),
        Text(
          label,
          style: text.bodySmall?.copyWith(
            color: AppColors.onSurfaceMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
