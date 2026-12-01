import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import '../config/env_config.dart';
import '../config/firebase/dev/firebase_options.dart' as dev;
import '../config/firebase/prod/firebase_options.dart' as prod;

class AppInitializer {
  static Future<void> initialize() async {
    await _initHydratedBloc();
    await _initFirebase();
  }

  static Future<void> _initFirebase() async {
    await Firebase.initializeApp(
      options: EnvConfig.isProd
          ? prod.DefaultFirebaseOptions.currentPlatform
          : dev.DefaultFirebaseOptions.currentPlatform,
    );
  }

  static Future<void> _initHydratedBloc() async {
    if (kIsWeb) {
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: HydratedStorageDirectory.web,
      );
    } else {
      final dir = await getApplicationDocumentsDirectory();
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: HydratedStorageDirectory(dir.path),
      );
    }
  }
}
