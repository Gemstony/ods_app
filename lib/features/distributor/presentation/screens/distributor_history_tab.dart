import 'dart:async';

import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../widgets/widgets.dart';
import '../../../shared/presentation/screens/delivery_detail_screen.dart';
import '../providers/distributor_history_providers.dart';

class DistributorHistoryTab extends ConsumerStatefulWidget {
  const DistributorHistoryTab({super.key});

  @override
  ConsumerState<DistributorHistoryTab> createState() =>
      _DistributorHistoryTabState();
}

class _DistributorHistoryTabState extends ConsumerState<DistributorHistoryTab> {
  final _searchController = TextEditingController();
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      final current = ref.read(distributorHistoryFilterProvider);
      ref.read(distributorHistoryFilterProvider.notifier).state =
          current.copyWith(
        search: value.trim().isEmpty ? null : value.trim(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(distributorHistoryFilterProvider);
    final deliveriesAsync = ref.watch(distributorHistoryProvider);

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
              AppTextField(
                controller: _searchController,
                label: context.l10n.search,
                hint: context.l10n.trackingId,
                prefixIcon: Icons.search,
                onChanged: _onSearchChanged,
                textInputAction: TextInputAction.search,
              ),
              const SizedBox(height: AppSpacing.sm),
              _GroupChips(current: filter.group),
              const SizedBox(height: AppSpacing.xs),
              _ServiceTypeDropdown(current: filter.serviceType),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: deliveriesAsync.when(
            loading: () => LoadingView(message: context.l10n.loadingDeliveries),
            error: (_, __) => ErrorView(
              message: context.l10n.couldNotLoadYourDeliveries,
              onRetry: () => ref.invalidate(distributorHistoryProvider),
            ),
            data: (deliveries) {
              if (deliveries.isEmpty) {
                final hasFilters =
                    filter.group != DistributorHistoryGroup.all ||
                        filter.serviceType != null ||
                        filter.search != null;
                return EmptyView(
                  title: context.l10n.noDeliveries,
                  subtitle: hasFilters
                      ? context.l10n.tryClearingTheFilters
                      : context.l10n.yourDeliveryHistoryWillAppearHere,
                  icon: Icons.receipt_long_outlined,
                  action: hasFilters
                      ? AppButton(
                          label: context.l10n.clearFilters,
                          onPressed: () {
                            _searchController.clear();
                            ref
                                .read(distributorHistoryFilterProvider.notifier)
                                .state = const DistributorHistoryFilter();
                          },
                          variant: AppButtonVariant.secondary,
                        )
                      : null,
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(distributorHistoryProvider);
                  await ref.read(distributorHistoryProvider.future);
                },
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.screenH),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: deliveries.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, i) => DeliveryCard(
                    delivery: deliveries[i],
                    onTap: () => _openDetail(deliveries[i]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openDetail(Delivery delivery) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DeliveryDetailScreen(
        delivery: delivery,
        showDistributorPayment: true,
        showDistributorVerification: true,
        onRefresh: () async {
          try {
            ref.invalidate(distributorHistoryProvider);
            ref.invalidate(distributorDeliveryDetailProvider(delivery.id));
            return await ref.read(
              distributorDeliveryDetailProvider(delivery.id).future,
            );
          } catch (_) {
            return null;
          }
        },
      ),
    ));
    ref.invalidate(distributorHistoryProvider);
  }
}

// ─────────────────────────────────────────────────────────────
// Group chips
// ─────────────────────────────────────────────────────────────

class _GroupChips extends ConsumerWidget {
  final DistributorHistoryGroup current;
  const _GroupChips({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final group in DistributorHistoryGroup.values) ...[
            ChoiceChip(
              label: Text(_labelFor(group)),
              selected: current == group,
              onSelected: (_) {
                final f = ref.read(distributorHistoryFilterProvider);
                ref.read(distributorHistoryFilterProvider.notifier).state =
                    f.copyWith(group: group);
              },
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
        ],
      ),
    );
  }

  static String _labelFor(DistributorHistoryGroup g) => switch (g) {
        DistributorHistoryGroup.all => messages.all,
        DistributorHistoryGroup.active => messages.active,
        DistributorHistoryGroup.delivered => messages.delivered,
        DistributorHistoryGroup.cancelled => messages.cancelled,
      };
}

// ─────────────────────────────────────────────────────────────
// Service type dropdown
// ─────────────────────────────────────────────────────────────

class _ServiceTypeDropdown extends ConsumerWidget {
  final ServiceType? current;
  const _ServiceTypeDropdown({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DropdownButtonFormField<ServiceType?>(
      value: current,
      decoration: const InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      ),
      items: [
        DropdownMenuItem<ServiceType?>(
          value: null,
          child: Text(context.l10n.allServices),
        ),
        DropdownMenuItem<ServiceType?>(
          value: ServiceType.receive,
          child: Text(context.l10n.receive),
        ),
        DropdownMenuItem<ServiceType?>(
          value: ServiceType.send,
          child: Text(context.l10n.send),
        ),
        DropdownMenuItem<ServiceType?>(
          value: ServiceType.regional,
          child: Text(context.l10n.regional),
        ),
      ],
      onChanged: (value) {
        final f = ref.read(distributorHistoryFilterProvider);
        ref.read(distributorHistoryFilterProvider.notifier).state =
            f.copyWith(serviceType: value);
      },
    );
  }
}
