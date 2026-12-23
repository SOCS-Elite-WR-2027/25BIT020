import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/reference_models.dart';

enum ServiceSort {
  name('Name (A–Z)'),
  category('Category'),
  popular('Popular first');

  const ServiceSort(this.label);
  final String label;
}

/// Loads the immutable read-only reference catalogue bundled in assets/data/.
/// User records never live here; they are stored separately in [PreferencesStore]
/// (and later in the local SQLite/Drift database).
class ReferenceDataRepository {
  ReferenceDataRepository._();

  static final ReferenceDataRepository instance = ReferenceDataRepository._();

  Future<void>? _loadFuture;
  List<ServiceCategory> _categories = const [];
  List<GovernmentService> _services = const [];
  String _lastVerified = '';

  bool get isLoaded => _loadFuture != null;
  String get lastVerified => _lastVerified;

  List<ServiceCategory> get categories => _categories;
  List<GovernmentService> get services => _services;

  /// Returns a fresh completed future once the parsed catalogue is cached, so
  /// callers in a different async zone are never blocked by a stale future.
  Future<void> get ready =>
      _services.isNotEmpty ? Future<void>.value() : load();

  Future<void> load() async {
    if (_services.isNotEmpty) return;
    final pending = _loadFuture;
    if (pending != null) return pending;
    final future = _load();
    _loadFuture = future;
    try {
      await future;
    } finally {
      _loadFuture = null;
    }
  }

  Future<void> _load() async {
    final categoryText = await rootBundle.loadString('assets/data/categories.json');
    final serviceText = await rootBundle.loadString('assets/data/services.json');
    final categoryJson = jsonDecode(categoryText) as Map<String, dynamic>;
    final serviceJson = jsonDecode(serviceText) as Map<String, dynamic>;

    final categories = [
      for (final item in (categoryJson['categories'] as List? ?? const []))
        ServiceCategory.fromJson(item as Map<String, dynamic>),
    ]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final services = [
      for (final item in (serviceJson['services'] as List? ?? const []))
        GovernmentService.fromJson(item as Map<String, dynamic>),
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    _categories = List.unmodifiable(categories);
    _services = List.unmodifiable(services);
    _lastVerified = serviceJson['lastVerified'] as String? ?? '';
  }

  ServiceCategory? categoryById(String id) {
    for (final category in _categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  GovernmentService? serviceById(String id) {
    for (final service in _services) {
      if (service.id == id) return service;
    }
    return null;
  }

  Map<String, int> get categoryCounts {
    final counts = <String, int>{for (final c in _categories) c.id: 0};
    for (final service in _services) {
      counts[service.categoryId] = (counts[service.categoryId] ?? 0) + 1;
    }
    return counts;
  }

  List<GovernmentService> get popularServices =>
      _services.where((s) => s.isPopular).toList(growable: false);

  List<GovernmentService> query({
    String search = '',
    String? categoryId,
    Jurisdiction? jurisdiction,
    bool verifiedOnly = false,
    ServiceSort sort = ServiceSort.name,
  }) {
    final term = search.trim().toLowerCase();
    final results = _services.where((service) {
      if (categoryId != null && categoryId != 'all' && service.categoryId != categoryId) {
        return false;
      }
      if (jurisdiction != null && service.jurisdiction != jurisdiction) return false;
      if (verifiedOnly && service.verificationStatus != VerificationStatus.verified) {
        return false;
      }
      if (term.isEmpty) return true;
      final category = categoryById(service.categoryId);
      final haystack = [
        service.name,
        service.department,
        service.shortDescription,
        service.overview,
        service.officialDomain,
        category?.name ?? '',
      ].join(' ').toLowerCase();
      return haystack.contains(term);
    }).toList();

    switch (sort) {
      case ServiceSort.name:
        results.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case ServiceSort.category:
        final order = {
          for (int i = 0; i < _categories.length; i++) _categories[i].id: i,
        };
        results.sort((a, b) {
          final byCategory = (order[a.categoryId] ?? 99).compareTo(order[b.categoryId] ?? 99);
          return byCategory != 0
              ? byCategory
              : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
      case ServiceSort.popular:
        results.sort((a, b) {
          final byPopular = (b.isPopular ? 1 : 0).compareTo(a.isPopular ? 1 : 0);
          return byPopular != 0
              ? byPopular
              : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
    }
    return results;
  }
}
