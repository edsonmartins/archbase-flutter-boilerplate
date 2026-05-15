import 'package:flutter/material.dart';

import '../bootstrap/app_services.dart';
import '../features/dashboard/dashboard_page.dart';
import '../features/home/home_shell.dart';
import '../features/item/item_list_page.dart';
import 'login_page.dart';
import 'settings_page.dart';
import 'splash_page.dart';

/// Roteador simples baseado em named routes — para apps pequenos é
/// suficiente. Para projetos maiores considere `go_router` ou
/// `auto_route`.
class AppRouter {
  AppRouter._();

  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const item = '/item';
  static const dashboard = '/dashboard';
  static const settings = '/settings';

  static Route<dynamic>? generate(
    RouteSettings settings,
    AppServices services,
  ) {
    switch (settings.name) {
      case AppRouter.splash:
        return _r(SplashPage(services: services));
      case AppRouter.login:
        return _r(LoginPage(services: services));
      case AppRouter.home:
        return _r(HomeShell(services: services));
      case AppRouter.item:
        return _r(const ItemListPage());
      case AppRouter.dashboard:
        return _r(const DashboardPage());
      case AppRouter.settings:
        return _r(SettingsPage(services: services));
    }
    return null;
  }

  static MaterialPageRoute<dynamic> _r(Widget child) =>
      MaterialPageRoute(builder: (_) => child);
}
