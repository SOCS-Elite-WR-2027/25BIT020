import 'package:flutter/material.dart';
import '../../core/widgets/empty_state.dart';
import '../../shared/widgets/demo_data_tag.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Government Services', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text('Search and filter verified schemes and services.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 12),
            const DemoDataTag(label: 'Directory catalogue will be added in Milestone M2'),
            const SizedBox(height: 24),
            EmptyState(
              icon: Icons.account_balance_outlined,
              title: 'Directory coming in M2',
              message: 'A verified, searchable catalogue of central and Tamil Nadu services will appear here. No unverified entries are shown.',
              action: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
