import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/dispatcher_ticket.dart';
import '../../../../widgets/widgets.dart';

/// Full request and dispatch details shared by Receiver and Manager views.
class RegionalDeliveryDetailsSheet extends StatelessWidget {
  final Delivery delivery;

  const RegionalDeliveryDetailsSheet({
    super.key,
    required this.delivery,
  });

  static Future<void> show(
    BuildContext context, {
    required Delivery delivery,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RegionalDeliveryDetailsSheet(delivery: delivery),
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
          key: const Key('regional-delivery-details-sheet'),
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusXl),
          ),
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.92,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenH,
                    AppSpacing.xs,
                    AppSpacing.screenH,
                    AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: AppSpacing.xxs,
                          decoration: BoxDecoration(
                            color: AppColors.border,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusMd,
                              ),
                            ),
                            child: const Icon(
                              Icons.local_shipping_rounded,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.l10n.regionalDeliveryDetails,
                                  style: text.titleSmall?.copyWith(
                                    color: AppColors.onSurfaceMuted,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  delivery.trackingId,
                                  key: const Key('regional-delivery-order-id'),
                                  style: text.titleMedium?.copyWith(
                                    color: AppColors.onSurface,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          DeliveryStatusChip(status: delivery.status),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: AppColors.borderSubtle),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenH,
                      AppSpacing.md,
                      AppSpacing.screenH,
                      AppSpacing.xl,
                    ),
                    children: [
                      _DetailsSection(
                        title: context.l10n.distributor,
                        icon: Icons.person_pin_circle_outlined,
                        accent: AppColors.primary,
                        entries: [
                          _DetailsEntry(
                            context.l10n.name,
                            _displayValue(delivery.distributorName),
                          ),
                          _DetailsEntry(
                            context.l10n.phoneNumber,
                            _displayValue(delivery.distributorPhone),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _DetailsSection(
                        title: context.l10n.recipientDestination,
                        icon: Icons.place_outlined,
                        accent: AppColors.accent,
                        entries: [
                          _DetailsEntry(
                            context.l10n.recipientName,
                            _displayValue(delivery.recipientName),
                          ),
                          _DetailsEntry(
                            context.l10n.phoneNumber,
                            _displayValue(delivery.recipientPhone),
                          ),
                          _DetailsEntry(
                            context.l10n.region,
                            _displayValue(delivery.destinationRegion),
                          ),
                          _DetailsEntry(
                            context.l10n.district,
                            _displayValue(delivery.destinationDistrict),
                          ),
                          _DetailsEntry(
                            context.l10n.busStopName,
                            _displayValue(delivery.destinationBusStop),
                          ),
                          if (_hasValue(delivery.destinationAddress))
                            _DetailsEntry(
                              context.l10n.additionalAddress,
                              delivery.destinationAddress!.trim(),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _DetailsSection(
                        title: context.l10n.orderRequest,
                        icon: Icons.receipt_long_outlined,
                        accent: AppColors.info,
                        entries: [
                          _DetailsEntry(
                            context.l10n.odsOrderId,
                            delivery.trackingId,
                          ),
                          _DetailsEntry(
                            context.l10n.deliveryRecord,
                            '#${delivery.id}',
                          ),
                          _DetailsEntry(
                            context.l10n.pickupBranch,
                            _displayValue(delivery.pickupBranchName),
                          ),
                          if (_hasValue(delivery.pickupBranchAddress))
                            _DetailsEntry(
                              context.l10n.branchAddress,
                              delivery.pickupBranchAddress!.trim(),
                            ),
                          _DetailsEntry(
                            context.l10n.requestCreated,
                            _formatDateTime(context, delivery.createdAt),
                          ),
                          _DetailsEntry(
                            context.l10n.odsDeliveryFee,
                            _money(delivery.odsDeliveryFee, delivery.currency),
                          ),
                          _DetailsEntry(
                            context.l10n.estimatedBusCargoFare,
                            _money(delivery.busCargoFare, delivery.currency),
                          ),
                          _DetailsEntry(
                            context.l10n.totalRecorded,
                            _money(delivery.totalAmount, delivery.currency),
                          ),
                          if (_hasValue(delivery.notes))
                            _DetailsEntry(
                              context.l10n.distributorNotes,
                              delivery.notes!.trim(),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _DetailsSection(
                        title: context.l10n.orderIdentifiersItems,
                        icon: Icons.inventory_2_outlined,
                        accent: AppColors.primaryDark,
                        entries: _orderEntries(),
                        emptyMessage: context.l10n.noOrderIdentifiersOrItemsRecorded,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _dispatchSection(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<_DetailsEntry> _orderEntries() {
    final entries = <_DetailsEntry>[];
    final items = delivery.items ?? const [];

    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      final orderId = item.exgoOrderId?.trim();
      if (orderId != null && orderId.isNotEmpty) {
        entries.add(_DetailsEntry(messages.orderId(index + 1), orderId));
      } else if (_hasValue(item.productName)) {
        entries.add(_DetailsEntry(messages.itemLabel(index + 1), item.displayLabel));
      }

      if (_hasValue(item.productCode)) {
        entries.add(
          _DetailsEntry(messages.itemCode(index + 1), item.productCode!.trim()),
        );
      }
      if (_hasValue(item.notes)) {
        entries.add(
          _DetailsEntry(messages.itemNotes(index + 1), item.notes!.trim()),
        );
      }
    }

    return entries;
  }

  Widget _dispatchSection(BuildContext context) {
    final ticket = delivery.dispatcherTicket;
    if (ticket == null) {
      return _DetailsSection(
        title: context.l10n.providerDispatch,
        icon: Icons.confirmation_number_outlined,
        accent: AppColors.warning,
        entries: [],
        emptyMessage:
            context.l10n.providerAndTicketDetailsWillAppearHereAfterDispatch,
      );
    }

    return _DetailsSection(
      title: context.l10n.providerDispatch,
      icon: Icons.confirmation_number_outlined,
      accent: AppColors.success,
      entries: _dispatchEntries(context, ticket),
    );
  }

  List<_DetailsEntry> _dispatchEntries(
    BuildContext context,
    DispatcherTicket ticket,
  ) {
    return [
      _DetailsEntry(context.l10n.provider, ticket.providerName),
      _DetailsEntry(context.l10n.providerType, ticket.providerTypeLabel),
      _DetailsEntry(
        context.l10n.ticketNumber,
        _displayValue(ticket.ticketNumber, fallback: context.l10n.notEntered),
      ),
      _DetailsEntry(context.l10n.routeFrom, ticket.routeFrom),
      _DetailsEntry(context.l10n.routeTo, ticket.routeTo),
      _DetailsEntry(
        context.l10n.transportFare,
        _money(ticket.transportFare, ticket.currency),
      ),
      _DetailsEntry(
        context.l10n.recordedBy,
        _displayValue(ticket.dispatcherName, fallback: context.l10n.manager),
      ),
      _DetailsEntry(
        context.l10n.dispatchTime,
        _formatDateTime(
          context,
          ticket.issuedAt ?? delivery.dispatchedAt ?? ticket.createdAt,
        ),
      ),
      _DetailsEntry(
        context.l10n.providerConfirmation,
        ticket.providerConfirmedAt == null
            ? context.l10n.notConfirmed
            : _formatDateTime(context, ticket.providerConfirmedAt),
      ),
      _DetailsEntry(
        context.l10n.ticketImage,
        _hasValue(ticket.ticketImagePath) ? context.l10n.attached : context.l10n.notAttached,
      ),
      if (_hasValue(ticket.notes))
        _DetailsEntry(context.l10n.dispatchNotes, ticket.notes!.trim()),
    ];
  }

  static String _displayValue(
    String? value, {
    String? fallback,
  }) {
    if (!_hasValue(value)) return fallback ?? messages.notRecorded;
    return value!.trim();
  }

  static bool _hasValue(String? value) => value?.trim().isNotEmpty == true;

  static String _money(double? value, String currency) {
    if (value == null) return messages.notRecorded;
    return '$currency ${value.toStringAsFixed(0)}';
  }

  static String _formatDateTime(BuildContext context, DateTime? value) {
    if (value == null) return context.l10n.notRecorded;
    final localValue = value.toLocal();
    final date = MaterialLocalizations.of(context).formatMediumDate(localValue);
    final time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(localValue),
    );
    return context.l10n.at(date, time);
  }
}

class _DetailsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color accent;
  final List<_DetailsEntry> entries;
  final String? emptyMessage;

  const _DetailsSection({
    required this.title,
    required this.icon,
    required this.accent,
    required this.entries,
    this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(icon, size: 18, color: accent),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: text.titleSmall?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (entries.isEmpty)
            Text(
              emptyMessage ?? context.l10n.noInformationRecorded,
              style: text.bodySmall?.copyWith(
                color: AppColors.onSurfaceMuted,
                height: 1.4,
              ),
            )
          else
            for (var index = 0; index < entries.length; index++) ...[
              if (index > 0)
                Divider(
                  height: AppSpacing.md,
                  color: AppColors.borderSubtle,
                ),
              _DetailsRow(entry: entries[index]),
            ],
        ],
      ),
    );
  }
}

class _DetailsEntry {
  final String label;
  final String value;

  const _DetailsEntry(this.label, this.value);
}

class _DetailsRow extends StatelessWidget {
  final _DetailsEntry entry;

  const _DetailsRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.label,
          style: text.labelSmall?.copyWith(
            color: AppColors.onSurfaceMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        SelectableText(
          entry.value,
          style: text.bodyMedium?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w600,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
