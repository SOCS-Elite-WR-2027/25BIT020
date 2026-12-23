import 'package:flutter/material.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/widgets/disclaimer_banner.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/search_field.dart';
import '../../data/models/reference_models.dart';
import '../../data/repositories/reference_data_repository.dart';
import 'catalogue_controller.dart';
import 'service_details_screen.dart';
import 'widgets/service_card.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final _searchController = TextEditingController();
  String _categoryId = 'all';
  Jurisdiction? _jurisdiction;
  bool _verifiedOnly = false;
  ServiceSort _sort = ServiceSort.name;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openService(BuildContext context, GovernmentService service) {
    CatalogueScope.of(context).recordView(service.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailsScreen(service: service),
      ),
    );
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _categoryId = 'all';
      _jurisdiction = null;
      _verifiedOnly = false;
      _sort = ServiceSort.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    final repository = ReferenceDataRepository.instance;
    return FutureBuilder<void>(
      future: repository.ready,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return EmptyState(
            icon: Icons.error_outline,
            title: 'Catalogue could not be loaded',
            message: 'The bundled reference catalogue is unavailable: ${snapshot.error}',
          );
        }
        return _buildContent(context, repository);
      },
    );
  }

  Widget _buildContent(BuildContext context, ReferenceDataRepository repository) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final catalogue = CatalogueScope.of(context);
    final counts = repository.categoryCounts;
    final results = repository.query(
      search: _searchController.text,
      categoryId: _categoryId,
      jurisdiction: _jurisdiction,
      verifiedOnly: _verifiedOnly,
      sort: _sort,
    );

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.lg, AppSizes.lg, AppSizes.lg, AppSizes.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('Government Services',
                          style: theme.textTheme.headlineSmall),
                    ),
                    PopupMenuButton<ServiceSort>(
                      tooltip: 'Sort services',
                      initialValue: _sort,
                      onSelected: (value) => setState(() => _sort = value),
                      itemBuilder: (context) => [
                        for (final option in ServiceSort.values)
                          PopupMenuItem<ServiceSort>(
                            value: option,
                            child: Text(option.label),
                          ),
                      ],
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(Icons.sort_rounded,
                            color: scheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Curated central & Tamil Nadu services · Official sources checked ${repository.lastVerified}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSizes.md),
                SearchField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              itemCount: repository.categories.length + 1,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return FilterChip(
                    label: Text('All (${repository.services.length})'),
                    selected: _categoryId == 'all',
                    onSelected: (_) => setState(() => _categoryId = 'all'),
                  );
                }
                final category = repository.categories[index - 1];
                return FilterChip(
                  avatar: Icon(category.icon, size: 16),
                  label: Text('${category.name} (${counts[category.id] ?? 0})'),
                  selected: _categoryId == category.id,
                  onSelected: (_) =>
                      setState(() => _categoryId = category.id),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.lg, AppSizes.sm, AppSizes.lg, AppSizes.sm,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ChoiceChip(
                    label: const Text('All jurisdictions'),
                    selected: _jurisdiction == null,
                    onSelected: (_) => setState(() => _jurisdiction = null),
                  ),
                  const SizedBox(width: 6),
                  ChoiceChip(
                    label: const Text('Central'),
                    selected: _jurisdiction == Jurisdiction.central,
                    onSelected: (_) =>
                        setState(() => _jurisdiction = Jurisdiction.central),
                  ),
                  const SizedBox(width: 6),
                  ChoiceChip(
                    label: const Text('Tamil Nadu'),
                    selected: _jurisdiction == Jurisdiction.stateTamilNadu,
                    onSelected: (_) => setState(
                        () => _jurisdiction = Jurisdiction.stateTamilNadu),
                  ),
                  const SizedBox(width: 6),
                  FilterChip(
                    label: const Text('Verified only'),
                    selected: _verifiedOnly,
                    onSelected: (value) =>
                        setState(() => _verifiedOnly = value),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
            child: Row(
              children: [
                Text(
                  '${results.length} ${results.length == 1 ? 'service' : 'services'}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Text(
                  'Sort: ${_sort.label}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.search_off_outlined,
                    title: 'No matching services',
                    message:
                        'Try a different search term or clear the active filters.',
                    action: OutlinedButton.icon(
                      onPressed: _resetFilters,
                      icon: const Icon(Icons.filter_alt_off_outlined),
                      label: const Text('Clear filters'),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.lg, 0, AppSizes.lg, AppSizes.lg,
                    ),
                    itemCount: results.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSizes.sm),
                    itemBuilder: (context, index) {
                      final service = results[index];
                      return ServiceCard(
                        service: service,
                        category: repository.categoryById(service.categoryId),
                        isFavourite: catalogue.isFavourite(service.id),
                        onOpen: () => _openService(context, service),
                        onToggleFavourite: () =>
                            catalogue.toggleFavourite(service.id),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.lg, 0, AppSizes.lg, AppSizes.md,
            ),
            child: const DisclaimerBanner(compact: true),
          ),
        ],
      ),
    );
  }
}
