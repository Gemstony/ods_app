import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../shared/providers/repository_providers.dart';
import '../providers/rider_dashboard_providers.dart';
import '../providers/rider_tasks_providers.dart';

/// Shared accept action for assigned deliveries on Home and Tasks.
class RiderAcceptTaskButton extends ConsumerStatefulWidget {
  final Delivery delivery;

  const RiderAcceptTaskButton({
    super.key,
    required this.delivery,
  });

  @override
  ConsumerState<RiderAcceptTaskButton> createState() =>
      _RiderAcceptTaskButtonState();
}

class _RiderAcceptTaskButtonState extends ConsumerState<RiderAcceptTaskButton> {
  bool _isAccepting = false;

  Future<void> _acceptTask() async {
    if (_isAccepting) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Accept this task?'),
        content: Text(
          'You are accepting to deliver ${widget.delivery.trackingId}. '
          'Be ready to pick it up from the branch.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Accept'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isAccepting = true);
    final result = await ref
        .read(deliveryRepositoryProvider)
        .acceptRiderDelivery(widget.delivery.id);
    if (!mounted) return;
    setState(() => _isAccepting = false);

    result.fold(
      onSuccess: (_) {
        ref.invalidate(riderTasksProvider);
        ref.invalidate(riderHomeProvider);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(const SnackBar(
            content: Text(
              'Task accepted. Open the Active tab to pick it up.',
            ),
          ));
      },
      onFailure: (failure) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(failure.message)));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: FilledButton.icon(
        onPressed: _isAccepting ? null : _acceptTask,
        icon: _isAccepting
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.check_circle_rounded),
        label: Text(_isAccepting ? 'Accepting…' : 'Accept task'),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
    );
  }
}
