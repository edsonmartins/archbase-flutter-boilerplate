import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';

import 'bootstrap/app_config.dart';
import 'bootstrap/app_services.dart';
import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa singletons da archbase_flutter (storage, API, cache,
  // connectivity, sync queue) usando o config do app.
  await ArchbaseBootstrap.init(config: appConfig);

  // Inicializa serviços específicos do app (auth + theme controller).
  final services = await initAppServices();

  runApp(ArchbaseStarterApp(services: services));
}

class ArchbaseStarterApp extends StatelessWidget {
  const ArchbaseStarterApp({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: services.themeController,
      builder: (context, _) {
        final tc = services.themeController;
        return MaterialApp(
          title: appConfig.appName,
          theme: ArchbaseTheme.light(
            fontScale: tc.fontScale,
            highContrast: tc.highContrast,
          ),
          darkTheme: ArchbaseTheme.dark(
            fontScale: tc.fontScale,
            highContrast: tc.highContrast,
          ),
          themeMode: tc.themeMode,
          onGenerateRoute: (settings) =>
              AppRouter.generate(settings, services),
          initialRoute: AppRouter.splash,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
