import 'package:flutter/material.dart';

/// Verification state of a bundled reference entry.
/// Only entries checked against an official gov.in / nic.in / tn.gov.in source
/// may use [verificationStatus.verified].
enum VerificationStatus {
  verified('Verified official source'),
  needsVerification('Needs verification'),
  demonstration('Demonstration data');

  const VerificationStatus(this.label);
  final String label;
}

enum Jurisdiction {
  central('Central'),
  stateTamilNadu('Tamil Nadu'),
  stateOther('Other State');

  const Jurisdiction(this.label);
  final String label;

  static Jurisdiction fromJson(String value) => switch (value) {
        'central' => Jurisdiction.central,
        'stateTamilNadu' => Jurisdiction.stateTamilNadu,
        _ => Jurisdiction.stateOther,
      };
}

VerificationStatus verificationStatusFromJson(String value) =>
    switch (value) {
      'verified' => VerificationStatus.verified,
      'needsVerification' => VerificationStatus.needsVerification,
      _ => VerificationStatus.demonstration,
    };

/// Immutable read-only reference category loaded from assets/data/categories.json.
class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.name,
    required this.iconName,
    required this.description,
    required this.sortOrder,
  });

  final String id;
  final String name;
  final String iconName;
  final String description;
  final int sortOrder;

  IconData get icon => switch (iconName) {
        'badge' => Icons.badge_outlined,
        'school' => Icons.school_outlined,
        'work' => Icons.work_outline,
        'family_restroom' => Icons.family_restroom_outlined,
        'health_and_safety' => Icons.health_and_safety_outlined,
        'agriculture' => Icons.agriculture_outlined,
        'home' => Icons.home_outlined,
        'elderly' => Icons.elderly_outlined,
        'account_balance_wallet' => Icons.account_balance_wallet_outlined,
        'storefront' => Icons.storefront_outlined,
        _ => Icons.account_balance_outlined,
      };

  factory ServiceCategory.fromJson(Map<String, dynamic> json) => ServiceCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        iconName: json['iconName'] as String,
        description: json['description'] as String? ?? '',
        sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      );
}

class EligibilityCriterion {
  const EligibilityCriterion({
    required this.id,
    required this.label,
    required this.question,
    required this.criterionType,
    required this.expectedAnswer,
    required this.helpText,
    required this.isVerified,
  });

  final String id;
  final String label;
  final String question;
  final String criterionType;
  final String expectedAnswer;
  final String helpText;
  final bool isVerified;

  factory EligibilityCriterion.fromJson(Map<String, dynamic> json) =>
      EligibilityCriterion(
        id: json['id'] as String,
        label: json['label'] as String,
        question: json['question'] as String,
        criterionType: json['criterionType'] as String? ?? 'text',
        expectedAnswer: json['expectedAnswer'] as String? ?? '',
        helpText: json['helpText'] as String? ?? '',
        isVerified: json['isVerified'] as bool? ?? false,
      );
}

class DocumentRequirement {
  const DocumentRequirement({
    required this.id,
    required this.name,
    required this.description,
    required this.isOptional,
    required this.isVerified,
  });

  final String id;
  final String name;
  final String description;
  final bool isOptional;
  final bool isVerified;

  factory DocumentRequirement.fromJson(Map<String, dynamic> json) =>
      DocumentRequirement(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        isOptional: json['isOptional'] as bool? ?? false,
        isVerified: json['isVerified'] as bool? ?? false,
      );
}

class ApplicationStep {
  const ApplicationStep({
    required this.order,
    required this.title,
    required this.description,
    required this.officialOnly,
  });

  final int order;
  final String title;
  final String description;
  final bool officialOnly;

  factory ApplicationStep.fromJson(Map<String, dynamic> json) => ApplicationStep(
        order: (json['order'] as num?)?.toInt() ?? 0,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        officialOnly: json['officialOnly'] as bool? ?? true,
      );
}

/// Immutable read-only reference service loaded from assets/data/services.json.
class GovernmentService {
  const GovernmentService({
    required this.id,
    required this.name,
    required this.department,
    required this.jurisdiction,
    required this.categoryId,
    required this.shortDescription,
    required this.overview,
    required this.whoCanApply,
    required this.eligibility,
    required this.ageCriteria,
    required this.incomeCriteria,
    required this.documents,
    required this.applicationSteps,
    required this.processingInformation,
    required this.officialUrl,
    required this.officialDomain,
    required this.importantNotes,
    required this.lastVerified,
    required this.verificationStatus,
    required this.sourceUrls,
    required this.isPopular,
    required this.isDemonstration,
  });

  final String id;
  final String name;
  final String department;
  final Jurisdiction jurisdiction;
  final String categoryId;
  final String shortDescription;
  final String overview;
  final String whoCanApply;
  final List<EligibilityCriterion> eligibility;
  final String ageCriteria;
  final String incomeCriteria;
  final List<DocumentRequirement> documents;
  final List<ApplicationStep> applicationSteps;
  final String processingInformation;
  final String officialUrl;
  final String officialDomain;
  final List<String> importantNotes;
  final String lastVerified;
  final VerificationStatus verificationStatus;
  final List<String> sourceUrls;
  final bool isPopular;
  final bool isDemonstration;

  bool get hasUnverifiedDetails =>
      verificationStatus != VerificationStatus.verified ||
      processingInformation.contains('Needs verification') ||
      (documents.isEmpty &&
          !importantNotes.any((n) => n.contains('no document') || n.contains('No documents')));

  bool get isOfficialDomain {
    final host = Uri.tryParse(officialUrl)?.host.toLowerCase() ?? '';
    return host == 'gov.in' ||
        host.endsWith('.gov.in') ||
        host == 'nic.in' ||
        host.endsWith('.nic.in');
  }

  factory GovernmentService.fromJson(Map<String, dynamic> json) =>
      GovernmentService(
        id: json['id'] as String,
        name: json['name'] as String,
        department: json['department'] as String,
        jurisdiction: Jurisdiction.fromJson(json['jurisdiction'] as String? ?? ''),
        categoryId: json['categoryId'] as String,
        shortDescription: json['shortDescription'] as String? ?? '',
        overview: json['overview'] as String? ?? '',
        whoCanApply: json['whoCanApply'] as String? ?? '',
        eligibility: const [],
        ageCriteria: json['ageCriteria'] as String? ?? '',
        incomeCriteria: json['incomeCriteria'] as String? ?? '',
        documents: [
          for (final item in (json['documents'] as List? ?? const []))
            DocumentRequirement.fromJson(item as Map<String, dynamic>),
        ],
        applicationSteps: [
          for (final item in (json['applicationSteps'] as List? ?? const []))
            ApplicationStep.fromJson(item as Map<String, dynamic>),
        ],
        processingInformation: json['processingInformation'] as String? ?? '',
        officialUrl: json['officialUrl'] as String,
        officialDomain: json['officialDomain'] as String,
        importantNotes: [
          for (final item in (json['importantNotes'] as List? ?? const []))
            item as String,
        ],
        lastVerified: json['lastVerified'] as String? ?? '',
        verificationStatus: verificationStatusFromJson(
          json['verificationStatus'] as String? ?? '',
        ),
        sourceUrls: [
          for (final item in (json['sourceUrls'] as List? ?? const []))
            item as String,
        ],
        isPopular: json['isPopular'] as bool? ?? false,
        isDemonstration: json['isDemonstration'] as bool? ?? false,
      );
}
