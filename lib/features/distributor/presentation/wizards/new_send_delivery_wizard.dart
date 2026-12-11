import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/models/delivery.dart';
import '../../../../data/models/delivery_input.dart';
import '../../../../data/models/branch.dart';
import 'steps/order_details_step.dart';
import 'steps/receive_branch_step.dart';
import 'steps/send_recipient_step.dart';
import 'steps/send_review_step.dart';
import 'steps/wizard_location_step.dart';

/// 5-step wizard for creating a Send delivery.
///
/// Steps:
///   0. Order details (EXGO or WhatsApp) — no contact phone
///   1. Choose pickup source (distributor location or branch)
///   2. Pickup location / branch
///   3. Recipient details (name + phone + destination address + GPS)
///   4. Review + price preview + submit
///
/// Ends with a `pending_payment` delivery ready for Phase 11's payment
/// flow. Pops with the created `Delivery` on success.
class NewSendDeliveryWizard extends StatefulWidget {
  const NewSendDeliveryWizard({super.key});

  @override
  State<NewSendDeliveryWizard> createState() => _NewSendDeliveryWizardState();
}

class _NewSendDeliveryWizardState extends State<NewSendDeliveryWizard> {
  static List<String> get _labels => [messages.order, messages.pickupSource, messages.pickup, messages.recipient, messages.review];

  int _step = 0;

  List<DeliveryItemInput> _items = const [];
  String _pickupAddress = '';
  Branch? _pickupBranch;
  bool _useBranch = false;
  double _pickupLatitude = 0;
  double _pickupLongitude = 0;
  String _recipientName = '';
  String _recipientPhone = '';
  String _destinationAddress = '';
  double _destinationLatitude = 0;
  double _destinationLongitude = 0;

  void _onOrderDetailsSubmitted({
    required List<DeliveryItemInput> items,
    required String pickupContactPhone,
  }) {
    // pickupContactPhone intentionally ignored for Send — the rider
    // contacts the recipient directly.
    setState(() {
      _items = items;
      _step = 1;
    });
  }

  void _onBranchSelected(Branch branch) {
    setState(() {
      _pickupBranch = branch;
      _pickupAddress = branch.address;
      _pickupLatitude = branch.latitude;
      _pickupLongitude = branch.longitude;
      _step = 3;
    });
  }

  void _onPickupSubmitted({
    required String address,
    required double latitude,
    required double longitude,
  }) {
    setState(() {
      _pickupAddress = address;
      _pickupLatitude = latitude;
      _pickupLongitude = longitude;
      _step = 3;
    });
  }

  void _onRecipientSubmitted({
    required String recipientName,
    required String recipientPhone,
    required String destinationAddress,
    required double destinationLatitude,
    required double destinationLongitude,
  }) {
    setState(() {
      _recipientName = recipientName;
      _recipientPhone = recipientPhone;
      _destinationAddress = destinationAddress;
      _destinationLatitude = destinationLatitude;
      _destinationLongitude = destinationLongitude;
      _step = 4;
    });
  }

  void _onBack() {
    if (_step == 0) {
      Navigator.of(context).pop();
    } else {
      setState(() => _step--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _onBack();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.newSend(_labels[_step])),
          leading: IconButton(
            icon: Icon(_step == 0 ? Icons.close : Icons.arrow_back),
            onPressed: _onBack,
          ),
        ),
        body: Column(
          children: [
            _WizardProgress(
              step: _step,
              total: _labels.length,
              label: _labels[_step],
            ),
            Expanded(child: _buildCurrentStep()),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    return switch (_step) {
      0 => OrderDetailsStep(
          serviceType: ServiceType.send,
          showContactPhone: false,
          onSubmitted: _onOrderDetailsSubmitted,
          onBack: _onBack,
        ),
      1 => _PickupSourceStep(
          onBranch: () => setState(() { _useBranch = true; _step = 2; }),
          onLocation: () {
            setState(() {
              _useBranch = false;
              _pickupBranch = null;
              _step = 2;
            });
          },
          onBack: _onBack,
        ),
      2 => _useBranch
          ? ReceiveBranchStep(onSelected: _onBranchSelected, onBack: _onBack)
          : WizardLocationStep(
          title: context.l10n.whereAreYouDispatchingFrom,
          subtitle:
              context.l10n.enterYourCurrentLocationThisIsWhereTheRider,
          onSubmitted: _onPickupSubmitted,
          onBack: _onBack,
        ),
      3 => SendRecipientStep(
          onSubmitted: _onRecipientSubmitted,
          onBack: _onBack,
        ),
      4 => SendReviewStep(
          items: _items,
          pickupBranch: _pickupBranch,
          pickupAddress: _pickupAddress,
          pickupLatitude: _pickupLatitude,
          pickupLongitude: _pickupLongitude,
          recipientName: _recipientName,
          recipientPhone: _recipientPhone,
          destinationAddress: _destinationAddress,
          destinationLatitude: _destinationLatitude,
          destinationLongitude: _destinationLongitude,
          onBack: _onBack,
        ),
      _ => const SizedBox.shrink(),
    };
  }
}

class _PickupSourceStep extends StatelessWidget {
  final VoidCallback onBranch;
  final VoidCallback onLocation;
  final VoidCallback onBack;
  const _PickupSourceStep({required this.onBranch, required this.onLocation, required this.onBack});

  @override
  Widget build(BuildContext context) => Column(children: [
    Expanded(child: Center(child: Padding(
      padding: EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(context.l10n.whereIsThePackage, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text(context.l10n.chooseThePickupPointARiderWillCollectThe),
      ]),
    ))),
    Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OutlinedButton.icon(onPressed: onLocation, icon: const Icon(Icons.my_location), label: Text(context.l10n.myLocation)),
      const SizedBox(height: 8),
      ElevatedButton.icon(onPressed: onBranch, icon: const Icon(Icons.store), label: Text(context.l10n.odsBranch)),
      TextButton(onPressed: onBack, child: Text(context.l10n.back)),
    ])),
  ]);
}

class _WizardProgress extends StatelessWidget {
  final int step;
  final int total;
  final String label;

  const _WizardProgress({
    required this.step,
    required this.total,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final progress = (step + 1) / total;

    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenH,
        AppSpacing.sm,
        AppSpacing.screenH,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                context.l10n.stepOf(step + 1, total),
                style: text.bodySmall?.copyWith(
                  color: AppColors.onSurfaceMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                label,
                style: text.labelLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: AppColors.borderSubtle,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
