import 'package:flutter/material.dart';
import '../../core/widgets/empty_state.dart';

class TrackerScreen extends StatelessWidget {
  const TrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Application Tracker', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text('Manually organize your application progress and reminders.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 24),
            EmptyState(
              icon: Icons.track_changes_outlined,
              title: 'No records yet',
              message: 'Application records, status tracking and reminders will be available in Milestone M4–M5.',
            ),
          ],
        ),
      ),
    );
  }
}
