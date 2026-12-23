import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/routing/route_paths.dart';
import '../../core/utils/preferences_store.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/services/services_screen.dart';
import '../../features/application_tracker/tracker_screen.dart';
import '../../features/favourites/favourites_screen.dart';
import '../../features/profile/profile_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.tabIndex,
    required this.preferences,
    required this.onThemeChanged,
  });

  final int tabIndex;
  final PreferencesStore preferences;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _index = widget.tabIndex;

  static const _tabs = <(String, IconData, IconData, String)>[
    ('Home', Icons.home_outlined, Icons.home, RoutePaths.home),
    ('Services', Icons.account_balance_outlined, Icons.account_balance, RoutePaths.services),
    ('Tracker', Icons.track_changes_outlined, Icons.track_changes, RoutePaths.tracker),
    ('Favourites', Icons.favorite_outline, Icons.favorite, RoutePaths.favourites),
    ('Profile', Icons.person_outline, Icons.person, RoutePaths.profile),
  ];

  void _select(int index) {
    if (index == _index) return;
    setState(() => _index = index);
  }

  Widget _page(int index) => switch (index) {
        0 => DashboardScreen(preferences: widget.preferences, onNavigateTab: _select),
        1 => const ServicesScreen(),
        2 => const TrackerScreen(),
        3 => const FavouritesScreen(),
        _ => ProfileScreen(preferences: widget.preferences, onThemeChanged: widget.onThemeChanged),
      };

  @override
  void didUpdateWidget(covariant AppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tabIndex != widget.tabIndex) {
      setState(() => _index = widget.tabIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 840;
    final body = _page(_index);

    return Scaffold(
      body: wide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: _select,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    for (final t in _tabs)
                      NavigationRailDestination(
                        icon: Icon(t.$2),
                        selectedIcon: Icon(t.$3),
                        label: Text(t.$1),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _constrain(body)),
              ],
            )
          : body,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _select,
              destinations: [
                for (final t in _tabs)
                  NavigationDestination(
                    icon: Icon(t.$2),
                    selectedIcon: Icon(t.$3),
                    label: t.$1,
                  ),
              ],
            ),
    );
  }

  Widget _constrain(Widget child) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: child,
        ),
      );
}
