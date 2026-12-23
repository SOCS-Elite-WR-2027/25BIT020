import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/routing/route_paths.dart';
import '../../core/utils/preferences_store.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/disclaimer_banner.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.preferences, required this.onThemeChanged});

  final PreferencesStore preferences;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final current = switch (Theme.of(context).platform) {
      _ => _modeLabel(Theme.of(context).brightness),
    };
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile & Settings', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: AppSizes.md),
            AppCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(Icons.person_outline_rounded, color: scheme.onPrimaryContainer, size: 30),
                  ),
                  const SizedBox(width: AppSizes.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(preferences.displayName.isEmpty ? 'Applya User' : preferences.displayName,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text('Local profile · No login required',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSizes.sm),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.sm),
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('System'), icon: Icon(Icons.brightness_auto_outlined)),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode_outlined)),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode_outlined)),
                ],
                selected: {_currentMode(context)},
                onSelectionChanged: (s) => onThemeChanged(s.first),
              ),
            ),
            const SizedBox(height: AppSizes.xs),
            Text('Current brightness: $current',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: AppSizes.lg),
            Text('Language', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSizes.sm),
            AppCard(
              child: Row(
                children: [
                  const Icon(Icons.language_outlined),
                  const SizedBox(width: AppSizes.md),
                  const Expanded(child: Text('English (Tamil preparation in progress)')),
                  Chip(label: Text('Default')),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            Text('About', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSizes.sm),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    title: const Text('About Applya'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).pushNamed(RoutePaths.about),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).pushNamed(RoutePaths.privacy),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            const DisclaimerBanner(),
          ],
        ),
      ),
    );
  }

  ThemeMode _currentMode(BuildContext context) {
    // Reconstruct from the persisted preference so the segmented button reflects user selection.
    return switch (preferences.themeMode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  String _modeLabel(Brightness b) => b == Brightness.dark ? 'Dark' : 'Light';
}
