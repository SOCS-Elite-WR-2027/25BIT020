import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/disclaimer_banner.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Applya')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppLogo(size: 76, showText: true),
          const SizedBox(height: 24),
          Text('Version 1.0.0 · Independent guidance application',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 24),
          const DisclaimerBanner(),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What Applya does', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'Applya helps you discover government schemes, understand published eligibility and documents, '
                    'follow application steps, and organize your personal application records offline. '
                    'Applya never submits applications on your behalf and never retrieves live government status.',
                    style: TextStyle(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Full disclaimer', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(AppStrings.disclaimer, style: TextStyle(height: 1.5)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
