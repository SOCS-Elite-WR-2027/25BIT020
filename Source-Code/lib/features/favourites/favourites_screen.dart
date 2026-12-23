import 'package:flutter/material.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/widgets/disclaimer_banner.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/repositories/reference_data_repository.dart';
import '../services/catalogue_controller.dart';
import '../services/service_details_screen.dart';
import '../services/widgets/service_card.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  void _openService(BuildContext context, String serviceId) {
    final service = ReferenceDataRepository.instance.serviceById(serviceId);
    if (service == null) return;
    CatalogueScope.of(context).recordView(service.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailsScreen(service: service),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repository = ReferenceDataRepository.instance;
    final catalogue = CatalogueScope.of(context);
    final saved = catalogue.favouriteServices(repository);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.lg, AppSizes.lg, AppSizes.lg, AppSizes.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Favourites', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  'Saved services stay on this device. Applya never syncs them.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: saved.isEmpty
                ? const EmptyState(
                    icon: Icons.favorite_outline,
                    title: 'No saved services',
                    message:
                        'Tap the heart on any service in the directory to keep it here for quick access.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.lg, 0, AppSizes.lg, AppSizes.lg,
                    ),
                    itemCount: saved.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSizes.sm),
                    itemBuilder: (context, index) {
                      final service = saved[index];
                      return ServiceCard(
                        service: service,
                        category: repository.categoryById(service.categoryId),
                        isFavourite: true,
                        onOpen: () => _openService(context, service.id),
                        onToggleFavourite: () =>
                            catalogue.toggleFavourite(service.id),
                      );
                    },
                  ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(
              AppSizes.lg, 0, AppSizes.lg, AppSizes.md,
            ),
            child: DisclaimerBanner(compact: true),
          ),
        ],
      ),
    );
  }
}
