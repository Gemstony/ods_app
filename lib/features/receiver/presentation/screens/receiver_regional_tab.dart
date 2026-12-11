import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/dispatcher_ticket.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../../../../widgets/widgets.dart';
import '../pdf/regional_manifest_pdf.dart';
import '../providers/receiver_history_providers.dart';
import '../providers/receiver_regional_providers.dart';
import '../widgets/regional_delivery_details_sheet.dart';

/// Regional dispatch operations at the origin branch.
///
/// Manager mode dispatches paid deliveries directly, without assignment.
/// The legacy receiver view remains in this file but is no longer in the
/// Receiver dashboard and its API access is denied.
///
/// `Confirm arrival` closes the loop from the ORIGIN branch's perspective
/// (Phase 9.5). The manager taps it only after the recipient or
/// bus provider has acknowledged receipt. Once confirmed, the delivery
/// drops out of the Regional tab and appears in History.
class ReceiverRegionalTab extends ConsumerStatefulWidget {
  final bool managerMode;

  const ReceiverRegionalTab({
    super.key,
    this.managerMode = false,
  });

  @override
  ConsumerState<ReceiverRegionalTab> createState() =>
      _ReceiverRegionalTabState();
}

class _ReceiverRegionalTabState extends ConsumerState<ReceiverRegionalTab> {
  final Set<int> _busyIds = <int>{};
  bool _selectionMode = false;
  bool _exporting = false;
  final Set<int> _selectedIds = <int>{};

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    final hasAccess = user != null &&
        (widget.managerMode ? user.isManager : user.dispatcherEnabled);
    if (!hasAccess) {
      return const _DispatcherGateMessage();
    }

    final async = widget.managerMode
        ? ref.watch(managerRegionalProvider)
        : ref.watch(receiverRegionalProvider);

    return async.when(
      loading: () => LoadingView(message: context.l10n.loadingRegionalDeliveries),
      error: (_, __) => ErrorView(
        message: context.l10n.couldNotLoadRegionalDeliveries,
        onRetry: _invalidateRegional,
      ),
      data: (_) => _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final filter = ref.watch(receiverRegionalFilterProvider);
    final regionalAsync = widget.managerMode
        ? ref.watch(managerRegionalProvider)
        : ref.watch(receiverRegionalProvider);
    final filtered = widget.managerMode
        ? ref.watch(filteredManagerRegionalProvider)
        : ref.watch(filteredReceiverRegionalProvider);
    final hasAny = (regionalAsync.valueOrNull ?? const <Delivery>[]).isNotEmpty;

    return Column(
      children: [
        _FilterBar(
          filter: filter,
          onChanged: (s) =>
              ref.read(receiverRegionalFilterProvider.notifier).setStatus(s),
          trailing: _selectionMode
              ? null
              : IconButton(
                  key: const Key('regional-select-mode-button'),
                  tooltip: context.l10n.selectDeliveries,
                  onPressed: filtered.isEmpty
                      ? null
                      : () => _enterSelectionMode(),
                  icon: const Icon(
                    Icons.checklist_rounded,
                    size: 20,
                    color: AppColors.primary,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
        ),
        if (_selectionMode) _buildSelectionBar(context, filtered),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await _refreshRegional();
            },
            child: filtered.isEmpty
                ? _buildEmptyScrollable(hasAny: hasAny)
                : _buildList(filtered),
          ),
        ),
        if (_selectionMode) _buildExportBar(context),
      ],
    );
  }

  void _invalidateRegional() {
    if (widget.managerMode) {
      ref.invalidate(managerRegionalProvider);
    } else {
      ref.invalidate(receiverRegionalProvider);
    }
  }

  Future<void> _refreshRegional() async {
    if (widget.managerMode) {
      ref.invalidate(managerRegionalProvider);
      await ref.read(managerRegionalProvider.future);
    } else {
      ref.invalidate(receiverRegionalProvider);
      await ref.read(receiverRegionalProvider.future);
    }
  }

  Widget _buildList(List<Delivery> regional) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.screenH),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: regional.length,
      itemBuilder: (context, i) {
        final delivery = regional[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: _RegionalDeliveryCard(
            delivery: delivery,
            managerMode: widget.managerMode,
            isBusy: _busyIds.contains(delivery.id),
            selectionMode: _selectionMode,
            selected: _selectedIds.contains(delivery.id),
            onToggleSelected: () => _toggleSelected(delivery.id),
            onOpenDetails: () {
              if (_selectionMode) {
                _toggleSelected(delivery.id);
                return;
              }
              RegionalDeliveryDetailsSheet.show(
                context,
                delivery: delivery,
              );
            },
            onLongPress: _selectionMode
                ? null
                : () => _enterSelectionMode(delivery.id),
            onAssign: () => _onAssignTap(delivery),
            onDispatch: () => _onDispatchTap(delivery),
            onConfirmArrival: () => _onConfirmArrivalTap(delivery),
          ),
        );
      },
    );
  }

  Widget _buildEmptyScrollable({required bool hasAny}) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.screenH),
      children: [
        const SizedBox(height: 80),
        hasAny
            ? _FilterEmptyState(
                onClear: () =>
                    ref.read(receiverRegionalFilterProvider.notifier).clear(),
              )
            : const _NoRegionalState(),
      ],
    );
  }

  // ─── Selection & PDF export ───────────────────────────────
  void _enterSelectionMode([int? initialId]) {
    setState(() {
      _selectionMode = true;
      if (initialId != null) _selectedIds.add(initialId);
    });
  }

  void _exitSelectionMode() {
    setState(() {
      _selectionMode = false;
      _selectedIds.clear();
    });
  }

  void _toggleSelected(int id) {
    setState(() {
      if (!_selectedIds.remove(id)) _selectedIds.add(id);
    });
  }

  void _toggleSelectAll(List<Delivery> filtered) {
    setState(() {
      final allSelected =
          filtered.isNotEmpty && _selectedIds.length == filtered.length;
      _selectedIds.clear();
      if (!allSelected) {
        _selectedIds.addAll(filtered.map((d) => d.id));
      }
    });
  }

  Widget _buildSelectionBar(BuildContext context, List<Delivery> filtered) {
    final l10n = context.l10n;
    final allSelected =
        filtered.isNotEmpty && _selectedIds.length == filtered.length;
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        0,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.cancel,
            onPressed: _exitSelectionMode,
            icon: const Icon(Icons.close_rounded, size: 20),
            visualDensity: VisualDensity.compact,
          ),
          Text(
            l10n.selectedDeliveries(_selectedIds.length),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed:
                filtered.isEmpty ? null : () => _toggleSelectAll(filtered),
            icon: Icon(
              allSelected
                  ? Icons.deselect_rounded
                  : Icons.select_all_rounded,
              size: 18,
            ),
            label: Text(allSelected ? l10n.deselectAll : l10n.selectAll),
          ),
        ],
      ),
    );
  }

  Widget _buildExportBar(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.borderSubtle),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenH,
        AppSpacing.sm,
        AppSpacing.screenH,
        AppSpacing.sm,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 44,
          width: double.infinity,
          child: FilledButton.icon(
            key: const Key('regional-export-share-pdf'),
            onPressed:
                _selectedIds.isEmpty || _exporting ? null : _exportSelectedPdf,
            icon: _exporting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.picture_as_pdf_rounded, size: 18),
            label: Text(
              _exporting ? l10n.preparingPdf : l10n.exportSharePdf,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _exportSelectedPdf() async {
    final source = widget.managerMode
        ? ref.read(managerRegionalProvider).valueOrNull
        : ref.read(receiverRegionalProvider).valueOrNull;
    final selected = (source ?? const <Delivery>[])
        .where((d) => _selectedIds.contains(d.id))
        .toList(growable: false);

    if (selected.isEmpty) {
      _showSnackbar(context.l10n.selectAtLeastOneDelivery);
      return;
    }

    setState(() => _exporting = true);
    try {
      final bytes = await RegionalManifestPdf.build(
        deliveries: selected,
        l10n: context.l10n,
        branchName: ref.read(currentUserProvider)?.branch?.name,
        generatedBy: ref.read(currentUserProvider)?.name,
      );
      if (!mounted) return;
      await Printing.sharePdf(
        bytes: bytes,
        filename: _manifestFileName(),
      );
      if (!mounted) return;
      _exitSelectionMode();
    } catch (_) {
      if (mounted) _showSnackbar(context.l10n.couldNotExportPdf);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  String _manifestFileName() {
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    return 'ods-regional-manifest-'
        '${now.year}${two(now.month)}${two(now.day)}-'
        '${two(now.hour)}${two(now.minute)}.pdf';
  }

  // ─── Assign flow ──────────────────────────────────────────
  Future<void> _onAssignTap(Delivery delivery) async {
    setState(() => _busyIds.add(delivery.id));

    final repo = ref.read(deliveryRepositoryProvider);
    final result = widget.managerMode
        ? await repo.assignManagerRegionalDispatcher(delivery.id)
        : await repo.assignRegionalDispatcher(delivery.id);

    if (!mounted) return;
    setState(() => _busyIds.remove(delivery.id));

    result.fold(
      onSuccess: (_) {
        _invalidateRegional();
        _showSnackbar(messages.dispatcherAssignedReadyToDispatch);
      },
      onFailure: (f) => _showSnackbar(f.message),
    );
  }

  // ─── Dispatch flow ────────────────────────────────────────
  Future<void> _onDispatchTap(Delivery delivery) async {
    final form = await showDialog<_DispatchFormResult>(
      context: context,
      builder: (_) => _DispatchFormDialog(delivery: delivery),
    );
    if (form == null || !mounted) return;

    setState(() => _busyIds.add(delivery.id));

    final repo = ref.read(deliveryRepositoryProvider);
    final result = widget.managerMode
        ? await repo.dispatchManagerRegionalProvider(
            delivery.id,
            providerName: form.providerName,
            providerType: form.providerType,
            ticketNumber: form.ticketNumber,
            routeFrom: form.routeFrom,
            routeTo: form.routeTo,
            transportFare: form.transportFare,
            notes: form.notes,
          )
        : await repo.dispatchRegionalProvider(
            delivery.id,
            providerName: form.providerName,
            providerType: form.providerType,
            ticketNumber: form.ticketNumber,
            routeFrom: form.routeFrom,
            routeTo: form.routeTo,
            transportFare: form.transportFare,
            notes: form.notes,
          );

    if (!mounted) return;
    setState(() => _busyIds.remove(delivery.id));

    result.fold(
      onSuccess: (d) {
        _invalidateRegional();
        final ticketNum = d.dispatcherTicket?.ticketNumber ?? 'created';
        final message = ticketNum == 'created' || ticketNum.isEmpty
            ? messages.dispatchedVia(form.providerName)
            : messages.dispatchedViaTicket(form.providerName, ticketNum);
        _showSnackbar(message);
      },
      onFailure: (f) => _showSnackbar(f.message),
    );
  }

  // ─── Confirm arrival flow (9.5) ───────────────────────────
  Future<void> _onConfirmArrivalTap(Delivery delivery) async {
    final destination = delivery.destinationRegion ?? messages.theDestination;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(messages.confirmArrivalLabel),
        content: Text(
          messages.confirmArrivalInstructions(delivery.trackingId, destination),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(messages.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(messages.confirm),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _busyIds.add(delivery.id));

    final repo = ref.read(deliveryRepositoryProvider);
    final result = widget.managerMode
        ? await repo.confirmManagerRegionalArrival(delivery.id)
        : await repo.confirmRegionalArrival(delivery.id);

    if (!mounted) return;
    setState(() => _busyIds.remove(delivery.id));

    result.fold(
      onSuccess: (_) {
        _invalidateRegional();
        ref.invalidate(receiverHistoryProvider);
        _showSnackbar(messages.arrivalConfirmedDeliveryComplete);
      },
      onFailure: (f) => _showSnackbar(f.message),
    );
  }

  void _showSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

// ─────────────────────────────────────────────────────────────
// Filter bar
// ─────────────────────────────────────────────────────────────

class _FilterBar extends StatelessWidget {
  final ReceiverRegionalFilter filter;
  final ValueChanged<DeliveryStatus?> onChanged;
  final Widget? trailing;

  const _FilterBar({
    required this.filter,
    required this.onChanged,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenH,
        AppSpacing.sm,
        AppSpacing.screenH,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip(context.l10n.all, null),
                  const SizedBox(width: 6),
                  _chip(context.l10n.paid, DeliveryStatus.paid),
                  const SizedBox(width: 6),
                  _chip(context.l10n.batched, DeliveryStatus.batched),
                  const SizedBox(width: 6),
                  _chip(context.l10n.assigned, DeliveryStatus.assigned),
                  const SizedBox(width: 6),
                  _chip(context.l10n.dispatched, DeliveryStatus.dispatched),
                ],
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }

  Widget _chip(String label, DeliveryStatus? status) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      selected: filter.status == status,
      onSelected: (_) => onChanged(status),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Regional delivery card
// ─────────────────────────────────────────────────────────────

class _RegionalDeliveryCard extends StatelessWidget {
  final Delivery delivery;
  final bool managerMode;
  final bool isBusy;
  final bool selectionMode;
  final bool selected;
  final VoidCallback onToggleSelected;
  final VoidCallback onOpenDetails;
  final VoidCallback? onLongPress;
  final VoidCallback onAssign;
  final VoidCallback onDispatch;
  final VoidCallback onConfirmArrival;

  const _RegionalDeliveryCard({
    required this.delivery,
    required this.managerMode,
    required this.isBusy,
    required this.selectionMode,
    required this.selected,
    required this.onToggleSelected,
    required this.onOpenDetails,
    this.onLongPress,
    required this.onAssign,
    required this.onDispatch,
    required this.onConfirmArrival,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ticket = delivery.dispatcherTicket;
    String? actionLabel;
    IconData? actionIcon;
    VoidCallback? actionCallback;

    if (managerMode &&
        const {
          DeliveryStatus.paid,
          DeliveryStatus.batched,
          DeliveryStatus.assigned,
        }.contains(delivery.status)) {
      actionLabel = context.l10n.dispatchViaProvider;
      actionIcon = Icons.local_shipping_rounded;
      actionCallback = onDispatch;
    } else if (!managerMode && delivery.status == DeliveryStatus.batched) {
      actionLabel = context.l10n.assignToMe;
      actionIcon = Icons.how_to_reg_rounded;
      actionCallback = onAssign;
    } else if (delivery.status == DeliveryStatus.assigned) {
      actionLabel = context.l10n.dispatchViaProvider;
      actionIcon = Icons.local_shipping_rounded;
      actionCallback = onDispatch;
    } else if (delivery.status == DeliveryStatus.dispatched) {
      actionLabel = context.l10n.confirmArrival;
      actionIcon = Icons.check_circle_rounded;
      actionCallback = onConfirmArrival;
    }

    final borderColor = selected
        ? AppColors.primary
        : delivery.status == DeliveryStatus.dispatched
            ? AppColors.success
            : AppColors.border;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: borderColor,
          width: selected || delivery.status == DeliveryStatus.dispatched
              ? 1.5
              : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              key: Key('regional-card-details-${delivery.id}'),
              onTap: selectionMode ? onToggleSelected : onOpenDetails,
              onLongPress: onLongPress,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (selectionMode)
                          Padding(
                            padding: const EdgeInsets.only(
                              right: AppSpacing.xs,
                            ),
                            child: Icon(
                              selected
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              size: 20,
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.onSurfaceMuted,
                            ),
                          )
                        else
                          const Icon(
                            Icons.local_shipping_rounded,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            delivery.trackingId,
                            style: text.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        DeliveryStatusChip(status: delivery.status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _destinationLine(context),
                    if (delivery.recipientName != null) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      _InfoRow(
                        icon: Icons.person_outline_rounded,
                        value: delivery.recipientName!,
                      ),
                    ],
                    if (delivery.busCargoFare != null &&
                        delivery.status != DeliveryStatus.dispatched) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      _InfoRow(
                        icon: Icons.payments_outlined,
                        value: context.l10n.estTransportFare(delivery.currency, delivery.busCargoFare!.toStringAsFixed(0)),
                      ),
                    ],
                    if (ticket != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _TicketBlock(ticket: ticket),
                    ],
                    if (!selectionMode) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            context.l10n.viewFullDetails,
                            style: text.labelMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xxs),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          if (!selectionMode &&
              actionLabel != null &&
              actionIcon != null) ...[
            Divider(height: 1, color: AppColors.borderSubtle),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: _ActionButton(
                label: actionLabel,
                icon: actionIcon,
                isBusy: isBusy,
                onPressed: actionCallback!,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _destinationLine(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final parts = <String>[];
    if (delivery.destinationRegion != null) {
      parts.add(delivery.destinationRegion!);
    }
    if (delivery.destinationDistrict != null) {
      parts.add(delivery.destinationDistrict!);
    }
    if (delivery.destinationBusStop != null) {
      parts.add(delivery.destinationBusStop!);
    }
    final value = parts.isEmpty ? context.l10n.regionalDestination : parts.join(' · ');
    return Row(
      children: [
        Icon(
          Icons.place_outlined,
          size: 14,
          color: AppColors.onSurfaceMuted,
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            value,
            style: text.bodySmall?.copyWith(color: AppColors.onSurface),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String value;
  const _InfoRow({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.onSurfaceMuted),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            value,
            style: text.bodySmall?.copyWith(color: AppColors.onSurface),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _TicketBlock extends StatelessWidget {
  final DispatcherTicket ticket;
  const _TicketBlock({required this.ticket});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.successSurface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.confirmation_number_rounded,
                size: 14,
                color: AppColors.success,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  ticket.ticketNumber == null ||
                          ticket.ticketNumber!.trim().isEmpty
                      ? ticket.providerName
                      : '${ticket.ticketNumber} · ${ticket.providerName}',
                  style: text.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${ticket.providerTypeLabel} · '
            '${ticket.routeFrom} → ${ticket.routeTo}',
            style: text.bodySmall?.copyWith(color: AppColors.onSurfaceMuted),
          ),
          const SizedBox(height: 2),
          Text(
            context.l10n.transportFareLabel(ticket.transportFareLabel),
            style: text.bodySmall?.copyWith(
              color: AppColors.onSurfaceMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isBusy;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.isBusy,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ElevatedButton.icon(
        onPressed: isBusy ? null : onPressed,
        icon: isBusy
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(icon, size: 18),
        label: Text(
          isBusy ? context.l10n.pleaseWait : label,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Regional provider dispatch form dialog
// ─────────────────────────────────────────────────────────────

class _DispatchFormResult {
  final String providerName;
  final String providerType;
  final String? ticketNumber;
  final String routeFrom;
  final String routeTo;
  final double? transportFare;
  final String? notes;

  const _DispatchFormResult({
    required this.providerName,
    required this.providerType,
    this.ticketNumber,
    required this.routeFrom,
    required this.routeTo,
    this.transportFare,
    this.notes,
  });
}

class _DispatchFormDialog extends StatefulWidget {
  final Delivery delivery;
  const _DispatchFormDialog({required this.delivery});

  @override
  State<_DispatchFormDialog> createState() => _DispatchFormDialogState();
}

class _DispatchFormDialogState extends State<_DispatchFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _providerName;
  late final TextEditingController _ticketNumber;
  late final TextEditingController _routeTo;
  late final TextEditingController _fare;
  late final TextEditingController _notes;
  String _providerType = 'bus';
  static const _routeFromOptions = [
    'Dar es Salaam',
    'Mbeya',
    'Mwanza',
    'Arusha',
  ];
  String _routeFrom = 'Dar es Salaam';

  @override
  void initState() {
    super.initState();
    _providerName = TextEditingController();
    _ticketNumber = TextEditingController();
    _routeTo = TextEditingController(
      text: widget.delivery.destinationRegion ?? '',
    );
    _fare = TextEditingController(
      text: widget.delivery.busCargoFare?.toStringAsFixed(0) ?? '',
    );
    _notes = TextEditingController();
  }

  @override
  void dispose() {
    _providerName.dispose();
    _ticketNumber.dispose();
    _routeTo.dispose();
    _fare.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fareText = _fare.text.trim();
    final fare = fareText.isEmpty ? null : double.tryParse(fareText);

    Navigator.of(context).pop(_DispatchFormResult(
      providerName: _providerName.text.trim(),
      providerType: _providerType,
      ticketNumber:
          _ticketNumber.text.trim().isEmpty ? null : _ticketNumber.text.trim(),
      routeFrom: _routeFrom,
      routeTo: _routeTo.text.trim(),
      transportFare: fare,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.dispatchLabel(widget.delivery.trackingId)),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _providerName,
                  decoration: InputDecoration(
                    labelText: context.l10n.providerName,
                    hintText: context.l10n.eGKilimanjaroExpress,
                  ),
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? context.l10n.labelRequired : null,
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _providerType,
                  decoration: InputDecoration(
                    labelText: context.l10n.providerType,
                  ),
                  items: [
                    DropdownMenuItem(value: 'bus', child: Text(context.l10n.bus)),
                    DropdownMenuItem(value: 'cargo', child: Text(context.l10n.cargo)),
                    DropdownMenuItem(value: 'other', child: Text(context.l10n.otherOption)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _providerType = v);
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _ticketNumber,
                  decoration: InputDecoration(
                    labelText: context.l10n.ticketNumberOptional,
                    hintText: context.l10n.eGTkt1234,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  key: const Key('route-from-dropdown'),
                  initialValue: _routeFrom,
                  decoration: InputDecoration(
                    labelText: context.l10n.routeFrom,
                  ),
                  items: _routeFromOptions
                      .map(
                        (region) => DropdownMenuItem(
                          value: region,
                          child: Text(region),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _routeFrom = value);
                    }
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _routeTo,
                  decoration: InputDecoration(
                    labelText: context.l10n.routeTo,
                  ),
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? context.l10n.labelRequired : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _fare,
                  decoration: InputDecoration(
                    labelText: context.l10n.transportFareOptional,
                    hintText: context.l10n.leaveBlankToUseEstimate,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final t = (v ?? '').trim();
                    if (t.isEmpty) return null;
                    final n = double.tryParse(t);
                    if (n == null || n < 0) return context.l10n.enterAValidNumberLabel;
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _notes,
                  decoration: InputDecoration(
                    labelText: context.l10n.notesOptional,
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(context.l10n.dispatch),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Non-dispatcher gate
// ─────────────────────────────────────────────────────────────

class _DispatcherGateMessage extends StatelessWidget {
  const _DispatcherGateMessage();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.surface,
              child: Icon(
                Icons.lock_outline_rounded,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              context.l10n.dispatcherAccessRequired,
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.l10n.askYourBranchManagerToEnableRegionalDispatcherPrivileges,
              style: text.bodyMedium?.copyWith(color: AppColors.onSurfaceMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Empty states
// ─────────────────────────────────────────────────────────────

class _NoRegionalState extends StatelessWidget {
  const _NoRegionalState();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.surface,
          child: Icon(
            Icons.local_shipping_outlined,
            size: 40,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.noRegionalDeliveries,
          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          context.l10n.regionalDeliveriesReadyForDispatchWillAppearHere,
          style: text.bodyMedium?.copyWith(color: AppColors.onSurfaceMuted),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _FilterEmptyState extends StatelessWidget {
  final VoidCallback onClear;
  const _FilterEmptyState({required this.onClear});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.surface,
          child: Icon(
            Icons.filter_alt_off_rounded,
            size: 40,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.noDeliveriesMatchYourFilter,
          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.md),
        TextButton.icon(
          onPressed: onClear,
          icon: const Icon(Icons.clear_rounded, size: 18),
          label: Text(context.l10n.clearFilter),
        ),
      ],
    );
  }
}
