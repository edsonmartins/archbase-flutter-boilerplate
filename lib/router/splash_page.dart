import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';

import '../bootstrap/app_services.dart';
import 'app_router.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return ArchbaseSplashScreen(
      appName: 'Archbase Starter',
      tagline: 'Construído com archbase_flutter',
      versionLabel: 'v1.0.0',
      bootstrap: () async {
        // Tarefa de bootstrap após init — ex.: refresh do token,
        // sync inicial, etc. O AuthService já foi inicializado em
        // initAppServices().
        return services.auth.currentUser.value;
      },
      onReady: (context, payload) {
        final isAuthenticated = payload != null;
        Navigator.of(context).pushReplacementNamed(
          isAuthenticated ? AppRouter.home : AppRouter.login,
        );
      },
      onError: (context, error) {
        // Em caso de falha, joga pra login (estado seguro).
        Navigator.of(context).pushReplacementNamed(AppRouter.login);
      },
    );
  }
}
