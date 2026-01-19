import 'package:creaditsea/core/di/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'app/config/Environment.dart';
import 'app/config/FeatureFlags.dart';

Future<void> bootstrap() async {
  // 1️⃣ Flutter bindings
  WidgetsFlutterBinding.ensureInitialized();

  // 2️⃣ Load environment flags (dev/prod)
  await Environment.init(
    production: bool.fromEnvironment('dart.vm.product'),
    version: '1.0.0',
  );

  // 3️⃣ Initialize Feature Flags (optional)
  await FeatureFlags.init();
  await setupLocator();

  // 4️⃣ Other services later if needed
  // await AnalyticsService.initialize();
  // await CrashlyticsService.initialize();
}
