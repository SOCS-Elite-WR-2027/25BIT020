import 'package:flutter/material.dart';
import '../../core/widgets/disclaimer_banner.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Your data stays on your device', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          const Text(
            'Applya works offline-first. Favourite services, document checklists, application records, '
            'reminders and preferences are stored locally on this device only. There is no account, '
            'no server sync, and no analytics tracking.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 16),
          const DisclaimerBanner(),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What we do not collect', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    '• Aadhaar numbers or biometric identifiers\n'
                    '• OTPs, passwords or banking credentials\n'
                    '• Keystrokes or screen recordings\n'
                    '• Automatic government status lookups',
                    style: TextStyle(height: 1.6),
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
                  Text('External links', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'When you open an official website, you leave Applya and are subject to that portal’s '
                    'own privacy policy and security practices. Always check that the address ends in gov.in, nic.in or tn.gov.in.',
                    style: TextStyle(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
