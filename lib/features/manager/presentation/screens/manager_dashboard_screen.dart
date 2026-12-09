import 'package:flutter/material.dart';

import '../../../../widgets/role_dashboard_scaffold.dart';
import 'manager_home_tab.dart';
import 'manager_deliveries_tab.dart';
import 'manager_packages_tab.dart';
import 'manager_regional_tab.dart';
import 'manager_settings_tab.dart';

class ManagerDashboardScreen extends StatelessWidget {
  const ManagerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RoleDashboardScaffold(
      title: 'Manager',
      tabs: const [
        RoleDashboardTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          body: ManagerHomeTab(),
        ),
        RoleDashboardTab(
          label: 'Deliveries',
          icon: Icons.local_shipping_rounded,
          body: ManagerDeliveriesTab(),
        ),
        RoleDashboardTab(
          label: 'Regional',
          icon: Icons.route_rounded,
          body: ManagerRegionalTab(),
        ),
        RoleDashboardTab(
          label: 'Packages',
          icon: Icons.inventory_2_rounded,
          body: ManagerPackagesTab(),
        ),
        RoleDashboardTab(
          label: 'Settings',
          icon: Icons.settings_rounded,
          body: ManagerSettingsTab(),
        ),
      ],
    );
  }
}
