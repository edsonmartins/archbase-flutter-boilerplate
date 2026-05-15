import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';

import '../bootstrap/app_services.dart';
import 'app_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return ArchbaseLoginScreen(
      appName: 'Archbase Starter',
      tagline: 'Faça login para continuar',
      onLogin: (username, password, rememberMe) async {
        try {
          await services.auth.login({
            'username': username,
            'password': password,
          });
          if (context.mounted) {
            Navigator.of(context).pushReplacementNamed(AppRouter.home);
          }
          return null;
        } on AuthException catch (e) {
          return e.message;
        } catch (e) {
          return e.toString();
        }
      },
    );
  }
}
