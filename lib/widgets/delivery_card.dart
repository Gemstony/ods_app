import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../data/models/delivery.dart';
import 'delivery_status_chip.dart';

/// A list-row card showing a delivery's essential information.
///
/// Used by:
///   - Distributor "My deliveries" (Phase 7)
///   - Manager "Branch deliveries" (Phase 6)
///   - Rider "Tasks" (Phase 8)
///
/// Layout:
///   [Service icon + label]              [Status chip]
///   Tracking ID
///   →  Destination line
///   [Fee amount]                         [Time ago / trailing]
///
/// The destination line adapts to the service:
///   Receive  → destination address ("To your location" if null)
///   Send     → "To {recipientName}" (or destination address)
///   Regional → "{region} · {district}"
///
/// All visual styling comes from the ODS theme — no per-screen overrides
/// needed. Override [trailing] to replace the "time ago" text with any
/// widget (e.g., a "Track" button).
class DeliveryCard extends StatelessWidget {
  final Delivery delivery;

  /// Called when the card is tapped. If null, the card is not tappable.
  final VoidCallback? onTap;

  /// Replaces the "time ago" text at the bottom-right with a custom widget.
  /// Useful for action buttons in contexts where the card is a full row.
  final Widget? trailing;

  /// When true and the delivery is a `send`, the recipient's name is
  /// used in the destination line. Set to false in Manager views where
  /// recipient PII should be hidden until the detail screen opens.
  final bool showRecipient;
  final bool showDistributorName;

  const DeliveryCard({
    super.key,
    required this.delivery,
    this.onTap,
    this.trailing,
    this.showRecipient = true,
    this.showDistributorName = false,
  });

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
              // ─── Service badge + status chip ──────────────────
              Row(
                children: [
                  _ServiceBadge(serviceType: delivery.serviceType),
                  const Spacer(),
                  DeliveryStatusChip(status: delivery.status),
                ],
              ),
              if (delivery.manualPaymentPending) ...[
                const SizedBox(height: AppSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warningSurface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.hourglass_top_rounded,
                          size: 15, color: AppColors.warning),
                      SizedBox(width: AppSpacing.xs),
                      Text(context.l10n.manualPaymentPendingApproval),
                    ],
                  ),
                ),
              ],
              if (delivery.status == DeliveryStatus.pending_payment &&
                  (delivery.paymentStatus == 'partial' ||
                      delivery.paymentStatus == 'rejected')) ...[
                const SizedBox(height: AppSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: delivery.paymentStatus == 'rejected'
                        ? AppColors.error.withValues(alpha: 0.1)
                        : AppColors.warningSurface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Text(
                    delivery.paymentStatus == 'rejected'
                        ? context.l10n.paymentRejectedBadge
                        : context.l10n.partialPayment,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: delivery.paymentStatus == 'rejected'
                          ? AppColors.error
                          : AppColors.warning,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xs),

              // ─── Tracking ID ─────────────────────────────────
              Text(
                delivery.trackingId,
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              if (showDistributorName &&
                  delivery.distributorName?.trim().isNotEmpty == true) ...[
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
                      child: Text(
                        delivery.distributorName!.trim(),
                        style: text.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.xxs),

              // ─── Destination line ────────────────────────────
              Row(
                children: [
                  Icon(
                    Icons.place_outlined,
                    size: 16,
                    color: AppColors.onSurfaceMuted,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Expanded(
                    child: Text(
                      _destinationLine(),
                      style: text.bodySmall?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),

              // ─── Fee + timestamp / trailing ──────────────────
              Row(
                children: [
                  Text(
                    delivery.totalAmountLabel,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const Spacer(),
                  trailing ??
                      Text(
                        _relativeTime(delivery.createdAt),
                        style: text.bodySmall?.copyWith(
                          color: AppColors.onSurfaceSubtle,
                        ),
                      ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _destinationLine() {
    if (delivery.isRegional) {
      final parts = <String>[];
      if (delivery.destinationRegion != null) {
        parts.add(delivery.destinationRegion!);
      }
      if (delivery.destinationDistrict != null) {
        parts.add(delivery.destinationDistrict!);
      }
      if (parts.isNotEmpty) return parts.join(' · ');
      return messages.regionalDestination;
    }

    if (delivery.isSend) {
      if (showRecipient && delivery.recipientName != null) {
        return messages.toLabel(delivery.recipientName!);
      }
      if (delivery.destinationAddress != null) {
        return delivery.destinationAddress!;
      }
      return messages.toRecipient;
    }

    // Receive
    return delivery.destinationAddress ?? messages.toYourLocation;
  }

  String _relativeTime(DateTime? dt) {
    if (dt == null) return '';
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return messages.justNow;
    if (diff.inMinutes < 60) return messages.mAgo(diff.inMinutes);
    if (diff.inHours < 24) return messages.hAgo(diff.inHours);
    if (diff.inDays < 7) return messages.dAgo(diff.inDays);
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

class _ServiceBadge extends StatelessWidget {
  final ServiceType serviceType;

  const _ServiceBadge({required this.serviceType});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (serviceType) {
      ServiceType.receive => (Icons.call_received_rounded, AppColors.primary),
      ServiceType.send => (Icons.call_made_rounded, AppColors.accent),
      ServiceType.regional => (Icons.local_shipping_rounded, AppColors.info),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: AppSpacing.xxs),
        Text(
          serviceType.displayLabel,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}
