import 'package:flutter/material.dart';

import '../../data/models/reference_models.dart';

/// Clearly distinguishes verified official references from entries that still
/// need verification or demonstration content. Uses icon + text (not colour only).
class VerificationBadge extends StatelessWidget {
  const VerificationBadge({
    super.key,
    required this.status,
    this.compact = false,
  });

  final VerificationStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (Color foreground, Color background, IconData icon, String label) =
        switch (status) {
      VerificationStatus.verified => (
          scheme.tertiary,
          scheme.tertiaryContainer,
          Icons.verified_outlined,
          compact ? 'Verified' : 'Verified official source',
        ),
      VerificationStatus.needsVerification => (
          scheme.error,
          scheme.errorContainer,
          Icons.help_outline_rounded,
          'Needs verification',
        ),
      VerificationStatus.demonstration => (
          scheme.onSurfaceVariant,
          scheme.surfaceContainerHighest,
          Icons.science_outlined,
          compact ? 'Demo data' : 'Demonstration data',
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: foreground),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
