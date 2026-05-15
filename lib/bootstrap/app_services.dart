import 'package:archbase_flutter/archbase_flutter.dart';

import '../auth/app_auth_service.dart';

/// Container leve com os serviços do app — passado pra árvore via
/// construtor (evita DI container). Para projetos maiores, considere
/// usar Riverpod (`archbase_flutter_riverpod`) ou GetX
/// (`archbase_flutter_getx`).
class AppServices {
  AppServices({
    required this.auth,
    required this.themeController,
  });

  final AppAuthService auth;
  final ArchbaseThemeController themeController;
}

/// Inicializa os serviços específicos do app — chamado depois de
/// `ArchbaseBootstrap.init`.
Future<AppServices> initAppServices() async {
  // Theme controller persistido (ler `.themeMode`, `.fontScale`,
  // `.highContrast` no MaterialApp).
  final themeController = ArchbaseThemeController(ArchbaseBootstrap.storage);
  await themeController.init();

  // AuthService — implemente performLogin/performRefresh em
  // lib/auth/app_auth_service.dart contra o seu backend real.
  final auth = AppAuthService(
    apiClient: ArchbaseBootstrap.api,
    tokens: ArchbaseTokenHolder(ArchbaseBootstrap.storage),
  );
  await auth.init();
  ArchbaseBootstrap.setAuthService(auth);

  return AppServices(auth: auth, themeController: themeController);
}
