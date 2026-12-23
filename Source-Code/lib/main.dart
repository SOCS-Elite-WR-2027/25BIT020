import 'package:flutter/material.dart';
import 'app.dart';
import 'core/utils/preferences_store.dart';
import 'data/repositories/reference_data_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = PreferencesStore();
  await preferences.init();
  await ReferenceDataRepository.instance.load();
  runApp(ApplyaApp(preferences: preferences));
}
