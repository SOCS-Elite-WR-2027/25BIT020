import 'package:flutter/material.dart';
import '../../core/widgets/empty_state.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Favourites', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 24),
            EmptyState(
              icon: Icons.favorite_outline,
              title: 'No saved services',
              message: 'Favourite services will appear here once the catalogue is available.',
            ),
          ],
        ),
      ),
    );
  }
}
