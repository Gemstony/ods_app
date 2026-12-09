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
      title: 'Delivery Agent',
      selectedIndexNotifier: _selectedTabIndex,
      tabs: [
        // Home (8.2)
        RoleDashboardTab(
          label: 'Home',
          icon: Icons.home_rounded,
          body: RiderHomeTab(
            onActiveTaskTap: () => _selectedTabIndex.value = _activeTabIndex,
          ),
        ),
        // Tasks (8.3)
        const RoleDashboardTab(
          label: 'Tasks',
          icon: Icons.assignment_rounded,
          body: RiderTasksTab(),
        ),
        // Active (8.4)
        const RoleDashboardTab(
          label: 'Active',
          icon: Icons.delivery_dining_rounded,
          body: RiderActiveTab(),
        ),
        // Profile (8.6)
        const RoleDashboardTab(
          label: 'Profile',
          icon: Icons.person_rounded,
          body: RiderProfileTab(),
        ),
      ],
    );
  }
}
