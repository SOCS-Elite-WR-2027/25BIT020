import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/utils/preferences_store.dart';
import '../../data/models/reference_models.dart';
import '../../data/repositories/reference_data_repository.dart';

/// Device-local user state for the read-only catalogue: favourites and
/// recently viewed service IDs. No personal or sensitive data is stored here.
class CatalogueController extends ChangeNotifier {
  CatalogueController(PreferencesStore preferences)
      : _preferences = preferences,
        _favourites = {...preferences.favouriteServiceIds},
        _recentlyViewed = List<String>.from(preferences.recentlyViewedServiceIds);

  final PreferencesStore _preferences;
  final Set<String> _favourites;
  final List<String> _recentlyViewed;

  Set<String> get favourites => Set.unmodifiable(_favourites);
  List<String> get recentlyViewed => List.unmodifiable(_recentlyViewed);

  bool isFavourite(String serviceId) => _favourites.contains(serviceId);

  Future<void> toggleFavourite(String serviceId) async {
    if (_favourites.contains(serviceId)) {
      _favourites.remove(serviceId);
    } else {
      _favourites.add(serviceId);
    }
    await _preferences.setFavouriteServiceIds(_favourites.toList());
    notifyListeners();
  }

  void recordView(String serviceId) {
    _recentlyViewed.remove(serviceId);
    _recentlyViewed.insert(0, serviceId);
    if (_recentlyViewed.length > PreferencesStore.maxRecentlyViewed) {
      _recentlyViewed.removeRange(
          PreferencesStore.maxRecentlyViewed, _recentlyViewed.length);
    }
    unawaited(_preferences.setRecentlyViewedServiceIds(_recentlyViewed));
    notifyListeners();
  }

  List<GovernmentService> favouriteServices(ReferenceDataRepository repository) =>
      _favourites
          .map(repository.serviceById)
          .whereType<GovernmentService>()
          .toList();

  List<GovernmentService> recentServices(ReferenceDataRepository repository,
          {int limit = 5}) =>
      _recentlyViewed
          .map(repository.serviceById)
          .whereType<GovernmentService>()
          .take(limit)
          .toList();
}

class CatalogueScope extends InheritedNotifier<CatalogueController> {
  const CatalogueScope({
    super.key,
    required CatalogueController controller,
    required super.child,
  }) : super(notifier: controller);

  static CatalogueController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CatalogueScope>();
    final controller = scope?.notifier;
    if (controller == null) {
      throw FlutterError('No CatalogueScope found above this widget.');
    }
    return controller;
  }
}
