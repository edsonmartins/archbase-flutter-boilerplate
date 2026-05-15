import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';

import '../bootstrap/app_services.dart';
import 'app_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return ArchbaseSettingsScreen(
      themeController: services.themeController,
      appName: 'Archbase Starter',
      appVersion: '1.0.0',
      onLogout: () async {
        await services.auth.logout();
        if (context.mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            AppRouter.login,
            (_) => false,
          );
        }
      },
    );
  }
}
