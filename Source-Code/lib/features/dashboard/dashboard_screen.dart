import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/preferences_store.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/disclaimer_banner.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/verification_badge.dart';
import '../../data/models/reference_models.dart';
import '../../data/repositories/reference_data_repository.dart';
import '../services/catalogue_controller.dart';
import '../services/service_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.preferences,
    required this.onNavigateTab,
  });

  final PreferencesStore preferences;
  final ValueChanged<int> onNavigateTab;

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  void _openService(BuildContext context, GovernmentService service) {
    CatalogueScope.of(context).recordView(service.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailsScreen(service: service),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final name = preferences.displayName.trim();
    final repository = ReferenceDataRepository.instance;
    final catalogue = CatalogueScope.of(context);
    final recent = catalogue.recentServices(repository);
    final favourites = catalogue.favouriteServices(repository);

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
                  const SizedBox(height: AppSizes.sm),
                  Row(
                    children: [
                      Icon(Icons.verified_user_outlined, size: 15, color: scheme.tertiary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${repository.services.length} services · Official sources checked ${repository.lastVerified}',
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                      ),
                    ],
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
                  const SizedBox(height: AppSizes.md),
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
                    height: 188,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: repository.popularServices.length,
                      separatorBuilder: (_, _) => const SizedBox(width: AppSizes.md),
                      itemBuilder: (_, i) {
                        final service = repository.popularServices[i];
                        return SizedBox(
                          width: 260,
                          child: AppCard(
                            onTap: () => _openService(context, service),
                            padding: const EdgeInsets.all(AppSizes.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                VerificationBadge(
                                    status: service.verificationStatus,
                                    compact: true),
                                const SizedBox(height: 8),
                                Text(service.name, maxLines: 2,
                                    style: Theme.of(context).textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(service.shortDescription, maxLines: 2,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                                const Spacer(),
                                Text('Official: ${service.officialDomain}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.primary)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(
                    title: 'Browse by category',
                    subtitle: '${repository.categories.length} service categories',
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
                    itemCount: repository.categories.length,
                    itemBuilder: (_, i) {
                      final category = repository.categories[i];
                      final count = repository.categoryCounts[category.id] ?? 0;
                      return AppCard(
                        onTap: () => onNavigateTab(1),
                        padding: const EdgeInsets.all(AppSizes.md),
                        child: Row(
                          children: [
                            Icon(category.icon, color: scheme.primary, size: 22),
                            const SizedBox(width: 10),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(category.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                                Text('$count ${count == 1 ? 'service' : 'services'}',
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant)),
                              ],
                            )),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(title: 'Recently viewed'),
                  const SizedBox(height: AppSizes.sm),
                  if (recent.isEmpty)
                    const AppCard(
                      padding: EdgeInsets.all(AppSizes.md),
                      child: Text('Services you open will appear here for quick access.',
                          style: TextStyle(fontSize: 13)),
                    )
                  else
                    AppCard(
                      padding: const EdgeInsets.all(AppSizes.sm),
                      child: Column(
                        children: [
                          for (final service in recent)
                            ListTile(
                              dense: true,
                              title: Text(service.name,
                                  style: Theme.of(context).textTheme.bodyMedium),
                              subtitle: Text(service.officialDomain,
                                  style: Theme.of(context).textTheme.labelSmall),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => _openService(context, service),
                            ),
                        ],
                      ),
                    ),
                  const SizedBox(height: AppSizes.xl),
                  SectionHeader(title: 'Favourite services', action: 'View', onAction: () => onNavigateTab(3)),
                  const SizedBox(height: AppSizes.sm),
                  if (favourites.isEmpty)
                    const AppCard(
                      padding: EdgeInsets.all(AppSizes.md),
                      child: Text('Save services you want to revisit using the favourite button.',
                          style: TextStyle(fontSize: 13)),
                    )
                  else
                    AppCard(
                      padding: const EdgeInsets.all(AppSizes.sm),
                      child: Column(
                        children: [
                          for (final service in favourites.take(3))
                            ListTile(
                              dense: true,
                              title: Text(service.name,
                                  style: Theme.of(context).textTheme.bodyMedium),
                              subtitle: Text(service.officialDomain,
                                  style: Theme.of(context).textTheme.labelSmall),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => _openService(context, service),
                            ),
                        ],
                      ),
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
