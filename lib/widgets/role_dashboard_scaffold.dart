import 'package:flutter/material.dart';

import 'logout_menu.dart';

/// One tab definition for a [RoleDashboardScaffold].
class RoleDashboardTab {
  final String label;
  final IconData icon;
  final Widget body;

  /// Optional floating action button shown only when this tab is active.
  /// A tab without one hides the FAB; a tab with one shows it in the
  /// Scaffold's standard bottom-right position.
  final Widget? floatingActionButton;

  const RoleDashboardTab({
    required this.label,
    required this.icon,
    required this.body,
    this.floatingActionButton,
  });
}

/// Shared layout used by every role dashboard:
///   - AppBar with role name + a "back to login" escape hatch
///   - Body that switches between tabs via [IndexedStack]
///   - Bottom [NavigationBar] with role-specific destinations
///   - Optional per-tab floating action button
///
/// All five role dashboards use this widget so navigation feel, animation
/// timing, spacing, and FAB placement stay consistent. Future phases
/// replace only the `body` of individual tabs — never the scaffold.
class RoleDashboardScaffold extends StatefulWidget {
  final String title;
  final List<RoleDashboardTab> tabs;
  final int initialIndex;
  final ValueNotifier<int>? selectedIndexNotifier;

  const RoleDashboardScaffold({
    super.key,
    required this.title,
    required this.tabs,
    this.initialIndex = 0,
    this.selectedIndexNotifier,
  }) : assert(tabs.length >= 2 && tabs.length <= 5,
            'NavigationBar supports 2–5 destinations.');

  @override
  State<RoleDashboardScaffold> createState() => _RoleDashboardScaffoldState();
}

class _RoleDashboardScaffoldState extends State<RoleDashboardScaffold> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = (widget.selectedIndexNotifier?.value ?? widget.initialIndex)
        .clamp(0, widget.tabs.length - 1);
    widget.selectedIndexNotifier?.addListener(_onExternalTabSelected);
  }

  @override
  void didUpdateWidget(covariant RoleDashboardScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndexNotifier == widget.selectedIndexNotifier) {
      return;
    }
    oldWidget.selectedIndexNotifier?.removeListener(_onExternalTabSelected);
    widget.selectedIndexNotifier?.addListener(_onExternalTabSelected);
    _setIndex(widget.selectedIndexNotifier?.value ?? widget.initialIndex);
  }

  @override
  void dispose() {
    widget.selectedIndexNotifier?.removeListener(_onExternalTabSelected);
    super.dispose();
  }

  void _onExternalTabSelected() {
    final requestedIndex = widget.selectedIndexNotifier?.value;
    if (requestedIndex != null) _setIndex(requestedIndex);
  }

  void _setIndex(int index) {
    final clampedIndex = index.clamp(0, widget.tabs.length - 1);
    if (clampedIndex != _index) setState(() => _index = clampedIndex);
  }

  void _onTabSelected(int i) {
    if (i == _index) return;
    _setIndex(i);
    if (widget.selectedIndexNotifier?.value != i) {
      widget.selectedIndexNotifier?.value = i;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: const [LogoutMenu()],
      ),
      body: IndexedStack(
        index: _index,
        children: [for (final tab in widget.tabs) tab.body],
      ),
      floatingActionButton: widget.tabs[_index].floatingActionButton,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _onTabSelected,
        destinations: [
          for (final tab in widget.tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}
