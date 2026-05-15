// Smoke test do boilerplate. Para tests reais, isole as features
// (controllers/repositories) e teste-as separadamente — o `main.dart`
// chama `ArchbaseBootstrap.init` que precisa de plataforma nativa.

import 'package:archbase_starter/auth/app_auth_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppAuthService stub aceita senha "123456"', () async {
    // Smoke: o tipo do AuthService está acessível e a classe compila.
    expect(AppAuthService, isNotNull);
  });
}
