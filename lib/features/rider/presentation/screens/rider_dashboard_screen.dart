import 'package:ods_app/l10n/messages.dart';
import 'package:flutter/material.dart';

import '../../../../widgets/role_dashboard_scaffold.dart';
import 'rider_active_tab.dart';
import 'rider_home_tab.dart';
import 'rider_profile_tab.dart';
import 'rider_tasks_tab.dart';

class RiderDashboardScreen extends StatefulWidget {
  const RiderDashboardScreen({super.key});

  @override
  State<RiderDashboardScreen> createState() => _RiderDashboardScreenState();
}

class _RiderDashboardScreenState extends State<RiderDashboardScreen> {
  static const _activeTabIndex = 2;
  final _selectedTabIndex = ValueNotifier<int>(0);

  @override
  void dispose() {
    _selectedTabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RoleDashboardScaffold(
      title: context.l10n.deliveryAgent,
      selectedIndexNotifier: _selectedTabIndex,
      tabs: [
        // Home (8.2)
        RoleDashboardTab(
          label: context.l10n.home,
          icon: Icons.home_rounded,
          body: RiderHomeTab(
            onActiveTaskTap: () => _selectedTabIndex.value = _activeTabIndex,
          ),
        ),
        // Tasks (8.3)
        RoleDashboardTab(
          label: context.l10n.tasks,
          icon: Icons.assignment_rounded,
          body: RiderTasksTab(),
        ),
        // Active (8.4)
        RoleDashboardTab(
          label: context.l10n.active,
          icon: Icons.delivery_dining_rounded,
          body: RiderActiveTab(),
        ),
        // Profile (8.6)
        RoleDashboardTab(
          label: context.l10n.profile,
          icon: Icons.person_rounded,
          body: RiderProfileTab(),
        ),
      ],
    );
  }
}
