import 'package:flutter/material.dart';

import '../../../receiver/presentation/screens/receiver_regional_tab.dart';

/// Regional dispatch operations for the manager's assigned branch.
///
/// Reuses the regional dispatch UI while using manager-only API endpoints.
class ManagerRegionalTab extends StatelessWidget {
  const ManagerRegionalTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const ReceiverRegionalTab(managerMode: true);
  }
}
