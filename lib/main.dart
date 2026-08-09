import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/services/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize local Hive database service before starting app
  await HiveService.init();

  runApp(
    const ProviderScope(
      child: AptFlowApp(),
    ),
  );
}
