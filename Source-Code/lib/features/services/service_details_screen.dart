import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/disclaimer_banner.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/verification_badge.dart';
import '../../data/models/reference_models.dart';
import '../../data/repositories/reference_data_repository.dart';
import 'catalogue_controller.dart';

class ServiceDetailsScreen extends StatefulWidget {
  const ServiceDetailsScreen({super.key, required this.service});

  final GovernmentService service;

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  Future<void> _openOfficialUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) {
      _showMessage('Invalid official link. Please check the official portal manually.');
      return;
    }
    try {
      if (await canLaunchUrl(uri)) {
        final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (!launched) _showMessage('Could not open the official portal.');
      } else {
        _showMessage('Internet or a browser is required to open the official portal.');
      }
    } catch (_) {
      _showMessage('Could not open the official portal. Check your internet connection.');
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final repository = ReferenceDataRepository.instance;
    final category = repository.categoryById(service.categoryId);
    final catalogue = CatalogueScope.of(context);
    final isFavourite = catalogue.isFavourite(service.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(category?.name ?? 'Service details'),
        actions: [
          IconButton(
            tooltip: isFavourite ? 'Remove from favourites' : 'Save to favourites',
            onPressed: () => catalogue.toggleFavourite(service.id),
            icon: Icon(
              isFavourite ? Icons.favorite : Icons.favorite_outline,
              color: isFavourite ? scheme.error : null,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VerificationBadge(status: service.verificationStatus),
              const SizedBox(height: AppSizes.md),
              Text(service.name, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(
                service.department,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoChip(Icons.public, service.jurisdiction.label),
                  if (category != null) _InfoChip(category.icon, category.name),
                  _InfoChip(Icons.language_outlined, service.officialDomain),
                  if (service.lastVerified.isNotEmpty)
                    _InfoChip(Icons.verified_user_outlined,
                        'Checked ${service.lastVerified}'),
                ],
              ),
              const SizedBox(height: AppSizes.lg),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _openOfficialUrl(service.officialUrl),
                      icon: const Icon(Icons.open_in_new_rounded),
                      label: const Text('Open official portal'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Applya opens the official government website; it never submits an application for you.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'About this service'),
              const SizedBox(height: AppSizes.sm),
              Text(service.overview, style: theme.textTheme.bodyMedium),
              if (service.whoCanApply.isNotEmpty) ...[
                const SizedBox(height: AppSizes.lg),
                const SectionHeader(title: 'Who can apply'),
                const SizedBox(height: AppSizes.sm),
                Text(service.whoCanApply, style: theme.textTheme.bodyMedium),
              ],
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Eligibility & criteria'),
              const SizedBox(height: AppSizes.sm),
              AppCard(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CriteriaRow(label: 'Age', value: service.ageCriteria),
                    const Divider(height: AppSizes.lg),
                    _CriteriaRow(label: 'Income', value: service.incomeCriteria),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Documents & information'),
              const SizedBox(height: AppSizes.sm),
              if (service.documents.isEmpty)
                _NeedsVerificationCard(
                  message: service.importantNotes.any(
                          (n) => n.toLowerCase().contains('no document'))
                      ? 'The official portal states that no documents or proof need to be uploaded for registration. Confirm the current requirement on the official portal.'
                      : 'Needs verification: a verified document checklist is not available in this catalogue. Check the official portal before gathering or submitting documents.',
                )
              else
                AppCard(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    children: [
                      for (int i = 0; i < service.documents.length; i++) ...[
                        if (i > 0) const Divider(height: AppSizes.lg),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.description_outlined,
                                size: 18, color: scheme.primary),
                            const SizedBox(width: AppSizes.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${service.documents[i].name}${service.documents[i].isOptional ? ' (optional)' : ''}',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  if (service.documents[i].description.isNotEmpty)
                                    const SizedBox(height: 2),
                                  Text(
                                    service.documents[i].description,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'How to apply (official steps)'),
              const SizedBox(height: AppSizes.sm),
              if (service.applicationSteps.isEmpty)
                _NeedsVerificationCard(
                  message:
                      'Needs verification: official application steps were not verified for this entry. Use only the official portal linked above.',
                )
              else
                AppCard(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final step in service.applicationSteps) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 13,
                              backgroundColor: scheme.primaryContainer,
                              child: Text(
                                '${step.order}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSizes.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(step.title,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 2),
                                  Text(step.description,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                          color: scheme.onSurfaceVariant)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (step != service.applicationSteps.last)
                          const Divider(height: AppSizes.lg),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Processing information'),
              const SizedBox(height: AppSizes.sm),
              Text(
                service.processingInformation.isEmpty
                    ? 'Needs verification on the official portal.'
                    : service.processingInformation,
                style: theme.textTheme.bodyMedium,
              ),
              if (service.importantNotes.isNotEmpty) ...[
                const SizedBox(height: AppSizes.lg),
                const SectionHeader(title: 'Important notes'),
                const SizedBox(height: AppSizes.sm),
                AppCard(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final note in service.importantNotes)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline_rounded,
                                  size: 16, color: scheme.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(note,
                                    style: theme.textTheme.bodySmall),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Official sources'),
              const SizedBox(height: AppSizes.sm),
              AppCard(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final source in service.sourceUrls)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          onTap: () => _openOfficialUrl(source),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.link_rounded,
                                  size: 16, color: scheme.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  source,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                      color: scheme.primary),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Text(
                      'Only gov.in, nic.in and tn.gov.in sources are used as verified official references.',
                      style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const DisclaimerBanner(),
              const SizedBox(height: AppSizes.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _CriteriaRow extends StatelessWidget {
  const _CriteriaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 72,
          child: Text(label,
              style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700)),
        ),
        const SizedBox(width: AppSizes.sm),
        Expanded(
          child: Text(
            value.isEmpty ? 'Needs verification on the official portal.' : value,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _NeedsVerificationCard extends StatelessWidget {
  const _NeedsVerificationCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: scheme.errorContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.help_outline_rounded,
              size: 18, color: scheme.error),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
