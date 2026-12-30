import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'background_sync.dart';
import 'core/riverpod/retry_policy.dart';
import 'core/storage/shared_preferences_provider.dart';
import 'features/spots/data/pending/workmanager_sync_scheduler.dart';
import 'features/spots/data/spot_data_providers.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Options générées par `flutterfire configure` (voir README).
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Chargé avant runApp pour que langue/thème soient connus dès la 1re frame
  // (pas de « flash » de la mauvaise langue au démarrage).
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        backgroundSyncSchedulerProvider.overrideWithValue(
          const WorkmanagerSyncScheduler(backgroundSyncDispatcher),
        ),
      ],
      retry: appRetryPolicy,
      child: const SpotShareApp(),
    ),
  );
}
