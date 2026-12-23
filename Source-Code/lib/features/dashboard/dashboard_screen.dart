import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/preferences_store.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/disclaimer_banner.dart';
import '../../core/widgets/section_header.dart';
import '../../shared/widgets/demo_data_tag.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.preferences,
    required this.onNavigateTab,
  });

  final PreferencesStore preferences;
  final ValueChanged<int> onNavigateTab;

  static const _categories = <(String, IconData)>[
    ('Identity & Certificates', Icons.badge_outlined),
    ('Education', Icons.school_outlined),
    ('Employment', Icons.work_outline),
    ('Women & Child', Icons.family_restroom_outlined),
    ('Health', Icons.health_and_safety_outlined),
    ('Agriculture', Icons.agriculture_outlined),
    ('Housing', Icons.home_outlined),
    ('Pension & Welfare', Icons.elderly_outlined),
    ('Financial Aid', Icons.account_balance_wallet_outlined),
    ('Business', Icons.storefront_outlined),
  ];

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final name = preferences.displayName.trim();
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSizes.lg, AppSizes.lg, AppSizes.lg, AppSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppLogo(size: 44),
                      const SizedBox(width: AppSizes.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AppStrings.appName, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: scheme.primary)),
                            Text('${_greeting()}${name.isEmpty ? '' : ', $name'}',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Profile',
                        onPressed: () => onNavigateTab(4),
                        icon: const Icon(Icons.person_outline_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.lg),
                  // Search entry (functional: navigates to services directory)
                  Material(
                    color: scheme.brightness == Brightness.dark ? const Color(0xFF1A2230) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => onNavigateTab(1),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, color: scheme.onSurfaceVariant),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text('Search government services...',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                            ),
                            const Icon(Icons.tune_rounded, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DemoDataTag(label: 'Demonstration data — catalogue verification in M2'),
                  const SizedBox(height: AppSizes.md),
                  // Quick access cards
                  SectionHeader(title: 'Quick access'),
                  const SizedBox(height: AppSizes.sm),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: AppSizes.md,
                    crossAxisSpacing: AppSizes.md,
                    childAspectRatio: 1.65,
                    children: [
                      _QuickCard(
                        icon: Icons.checklist_rounded,
                        title: 'Document Checklist',
                        subtitle: 'Prepare before applying',
                        color: AppColors.seed,
                        onTap: () => onNavigateTab(1),
                      ),
                      _QuickCard(
                        icon: Icons.track_changes_rounded,
                        title: 'Application Tracker',
                        subtitle: 'Organize your progress',
                        color: AppColors.success,
                        onTap: () => onNavigateTab(2),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(
                    title: 'Popular services',
                    action: 'See all',
                    onAction: () => onNavigateTab(1),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  SizedBox(
                    height: 180,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      separatorBuilder: (_, _) => const SizedBox(width: AppSizes.md),
                      itemBuilder: (_, i) => SizedBox(
                        width: 250,
                        child: AppCard(
                          onTap: () => onNavigateTab(1),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: scheme.primaryContainer,
                                    child: Icon(_popular[i].$2, color: scheme.onPrimaryContainer),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(_popular[i].$1, maxLines: 2,
                                      style: Theme.of(context).textTheme.titleMedium)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(_popular[i].$3, maxLines: 2,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                              const Spacer(),
                              const Text('Sample entry · Not verified',
                                  style: TextStyle(fontSize: 11, fontStyle: FontStyle.italic)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(
                    title: 'Browse by category',
                    subtitle: '10 service categories',
                    action: 'Explore',
                    onAction: () => onNavigateTab(1),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: AppSizes.md,
                      crossAxisSpacing: AppSizes.md,
                      childAspectRatio: 2.1,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (_, i) => AppCard(
                      onTap: () => onNavigateTab(1),
                      padding: const EdgeInsets.all(AppSizes.md),
                      child: Row(
                        children: [
                          Icon(_categories[i].$2, color: scheme.primary, size: 22),
                          const SizedBox(width: 10),
                          Expanded(child: Text(_categories[i].$1,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(title: 'Recently viewed'),
                  const SizedBox(height: AppSizes.sm),
                  const AppCard(
                    child: Text('Services you open will appear here for quick access.',
                        style: TextStyle(fontSize: 13)),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(title: 'Favourite services', action: 'View', onAction: () => onNavigateTab(3)),
                  const SizedBox(height: AppSizes.sm),
                  const AppCard(
                    child: Text('Save services you want to revisit using the favourite button.',
                        style: TextStyle(fontSize: 13)),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  const DisclaimerBanner(),
                  const SizedBox(height: AppSizes.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const _popular = <(String, IconData, String)>[
    ('Aadhaar Services', Icons.fingerprint_outlined, 'Identity proof updates (Demo placeholder)'),
    ('Birth Certificate', Icons.baby_changing_station_outlined, 'Civil registration guidance (Demo placeholder)'),
    ('TN Housing Scheme', Icons.home_outlined, 'Housing assistance guidance (Demo placeholder)'),
  ];
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 8),
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
          const SizedBox(height: 2),
          Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
