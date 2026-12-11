import 'package:ods_app/l10n/messages.dart';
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
      title: context.l10n.manager,
      tabs: [
        RoleDashboardTab(
          label: context.l10n.home,
          icon: Icons.dashboard_rounded,
          body: ManagerHomeTab(),
        ),
        RoleDashboardTab(
          label: context.l10n.deliveries,
          icon: Icons.local_shipping_rounded,
          body: ManagerDeliveriesTab(),
        ),
        RoleDashboardTab(
          label: context.l10n.regional,
          icon: Icons.route_rounded,
          body: ManagerRegionalTab(),
        ),
        RoleDashboardTab(
          label: context.l10n.packages,
          icon: Icons.inventory_2_rounded,
          body: ManagerPackagesTab(),
        ),
        RoleDashboardTab(
          label: context.l10n.settings,
          icon: Icons.settings_rounded,
          body: ManagerSettingsTab(),
        ),
      ],
    );
  }
}
