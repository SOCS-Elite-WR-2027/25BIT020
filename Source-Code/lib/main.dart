import 'package:flutter/material.dart';
import 'app.dart';
import 'core/utils/preferences_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = PreferencesStore();
  await preferences.init();
  runApp(ApplyaApp(preferences: preferences));
}
